import os
import subprocess
import tempfile
import unittest
from pathlib import Path
from unittest import mock

from openpilot.common.spinner import Spinner
from openpilot.system.manager import build

POINTER = b"version https://git-lfs.github.com/spec/v1\noid sha256:" + b"0" * 64 + b"\nsize 4096\n"
BIG_MODEL = "openpilot/selfdrive/modeld/models/big_driving_tinygrad.pkl"
DRIVING_ONNX = "openpilot/selfdrive/modeld/models/driving_supercombo.onnx"
DM_ONNX = "openpilot/selfdrive/modeld/models/dmonitoring_model.onnx"

# fails as often as the fail_count file says, then downloads model.bin
LFS_SH = """#!/bin/sh
echo "$@" >> calls
if [ "$(wc -l < calls)" -le "$(cat fail_count)" ]; then
  echo "HTTP Error 404: Not Found"
  exit 1
fi
printf 'weights' > model.bin
mkdir -p openpilot/selfdrive/modeld/models
printf 'onnx' > openpilot/selfdrive/modeld/models/driving_supercombo.onnx
printf 'onnx' > openpilot/selfdrive/modeld/models/dmonitoring_model.onnx
"""


class FakeSpinner(Spinner):
  def __init__(self):
    self.spinner_proc = None
    self.texts = []

  def update(self, spinner_text: str):
    self.texts.append(spinner_text)


class TestBuildLfs(unittest.TestCase):
  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    self.repo = self.tmp.name

    files = {
      ".gitattributes": b"*.bin filter=lfs\n*.pkl filter=lfs\n",
      "model.bin": POINTER,
      "font.bin": b"\x00" * 2048,
      "notes.txt": POINTER,
      BIG_MODEL: POINTER,
      "tools/lfs.sh": LFS_SH.encode(),
      "fail_count": b"0\n",
    }
    for name, data in files.items():
      path = Path(self.repo, name)
      path.parent.mkdir(parents=True, exist_ok=True)
      path.write_bytes(data)
    os.chmod(Path(self.repo, "tools/lfs.sh"), 0o755)

    # add the files as they are, whichever LFS client this machine has
    raw = ["-c", "filter.lfs.process=", "-c", "filter.lfs.clean=", "-c", "filter.lfs.smudge=", "-c", "filter.lfs.required=false"]
    subprocess.check_call(["git", "init", "-q"], cwd=self.repo)
    subprocess.check_call(["git", *raw, "add", "."], cwd=self.repo)

    self.online = mock.Mock(return_value=False)
    for name, value in (("online", self.online), ("LFS_RETRY_DELAY", 0), ("LFS_MAX_ONLINE_FAILURES", 3)):
      patcher = mock.patch.object(build, name, value)
      patcher.start()
      self.addCleanup(patcher.stop)

  def calls(self) -> list[str]:
    path = Path(self.repo, "calls")
    return path.read_text().splitlines() if path.exists() else []

  def test_lfs_pointers(self):
    # not the downloaded file, the file LFS doesn't track, or the big model
    self.assertEqual(build.lfs_pointers(self.repo), ["model.bin"])

    with tempfile.TemporaryDirectory() as not_a_repo:
      self.assertEqual(build.lfs_pointers(not_a_repo), [])

  def test_build_onnx_pointers_without_git(self):
    onnx_dir = Path(self.repo, "openpilot/selfdrive/modeld/models")
    onnx_dir.mkdir(parents=True, exist_ok=True)
    (onnx_dir / "driving_supercombo.onnx").write_bytes(POINTER)
    self.assertEqual(build.build_onnx_pointers(self.repo), [DRIVING_ONNX])
    self.assertEqual(build.lfs_pointers(self.repo), sorted([DRIVING_ONNX, "model.bin"]))

  def test_ensure_build_onnx_models(self):
    onnx_dir = Path(self.repo, "openpilot/selfdrive/modeld/models")
    onnx_dir.mkdir(parents=True, exist_ok=True)
    (onnx_dir / "driving_supercombo.onnx").write_bytes(POINTER)
    (onnx_dir / "dmonitoring_model.onnx").write_bytes(b"onnx")
    with self.assertRaisesRegex(RuntimeError, "Driving models were not downloaded"):
      build.ensure_build_onnx_models(self.repo)

  def test_fetch_when_only_onnx_models_are_pointers(self):
    Path(self.repo, "model.bin").write_bytes(b"weights")
    onnx_dir = Path(self.repo, "openpilot/selfdrive/modeld/models")
    onnx_dir.mkdir(parents=True, exist_ok=True)
    (onnx_dir / "driving_supercombo.onnx").write_bytes(POINTER)
    (onnx_dir / "dmonitoring_model.onnx").write_bytes(POINTER)

    spinner = FakeSpinner()
    self.assertTrue(build.fetch_lfs_files(spinner, self.repo))
    self.assertEqual(build.build_onnx_pointers(self.repo), [])

  def test_nothing_to_fetch(self):
    Path(self.repo, "model.bin").write_bytes(b"weights")
    self.assertFalse(build.fetch_lfs_files(FakeSpinner(), self.repo))
    self.assertEqual(self.calls(), [])

  def test_fetch(self):
    spinner = FakeSpinner()
    self.assertTrue(build.fetch_lfs_files(spinner, self.repo))
    self.assertEqual(self.calls(), [f"pull --exclude {build.LFS_FETCH_EXCLUDE}"])
    self.assertEqual(spinner.texts, ["finishing update"])
    self.assertEqual(build.lfs_pointers(self.repo), [])

  def test_waits_for_a_connection(self):
    Path(self.repo, "fail_count").write_text("5\n")
    spinner = FakeSpinner()
    self.assertTrue(build.fetch_lfs_files(spinner, self.repo))
    self.assertEqual(len(self.calls()), 6)
    self.assertEqual(spinner.texts[-1], "waiting for internet to finish update")
    self.assertEqual(build.lfs_pointers(self.repo), [])

  def test_reports_a_download_that_fails_online(self):
    Path(self.repo, "fail_count").write_text("100\n")
    self.online.return_value = True
    with self.assertRaisesRegex(RuntimeError, "HTTP Error 404"):
      build.fetch_lfs_files(FakeSpinner(), self.repo)
    self.assertEqual(len(self.calls()), 3)


if __name__ == "__main__":
  unittest.main()
