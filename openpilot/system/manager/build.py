#!/usr/bin/env python3
import sys
import os
import subprocess
import fnmatch
import socket
import time
from typing import NoReturn

# NOTE: Do NOT import anything here that needs be built (e.g. params)
from openpilot.common.basedir import BASEDIR
from openpilot.common.spinner import Spinner
from openpilot.common.text_window import TextWindow
from openpilot.common.hardware import HARDWARE, AGNOS

LFS_POINTER_PREFIX = b"version https://git-lfs.github.com/spec/v1\n"
# model compile reads these directly; always check them even if git ls-files is unavailable
BUILD_ONNX_MODELS = (
  "openpilot/selfdrive/modeld/models/dmonitoring_model.onnx",
  "openpilot/selfdrive/modeld/models/driving_supercombo.onnx",
)
# only runs on an external GPU and is too big to wait for at boot, updated fetches it with the next update
LFS_FETCH_EXCLUDE = "openpilot/selfdrive/modeld/models/big_*"
LFS_HOST = "huggingface.co"
LFS_RETRY_DELAY = 5.
LFS_MAX_ONLINE_FAILURES = 20


def is_lfs_pointer(path: str) -> bool:
  try:
    with open(path, "rb") as f:
      return f.read(len(LFS_POINTER_PREFIX)) == LFS_POINTER_PREFIX
  except OSError:
    return False


def build_onnx_pointers(basedir: str = BASEDIR) -> list[str]:
  return [rel for rel in BUILD_ONNX_MODELS if is_lfs_pointer(os.path.join(basedir, rel))]


def lfs_pointers(basedir: str = BASEDIR) -> list[str]:
  """LFS files whose contents were never downloaded."""
  pointers = set(build_onnx_pointers(basedir))
  try:
    tracked = subprocess.check_output(["git", "ls-files", "-z", ":(attr:filter=lfs)"], cwd=basedir, stderr=subprocess.DEVNULL)
  except (OSError, subprocess.CalledProcessError):
    return sorted(pointers)

  for name in filter(None, tracked.decode(errors="surrogateescape").split("\0")):
    path = os.path.join(basedir, name)
    try:
      if fnmatch.fnmatchcase(name, LFS_FETCH_EXCLUDE) or os.path.islink(path) or os.path.getsize(path) > 1024:
        continue
      if is_lfs_pointer(path):
        pointers.add(name)
    except OSError:
      continue
  return sorted(pointers)


def ensure_build_onnx_models(basedir: str = BASEDIR) -> None:
  pending = build_onnx_pointers(basedir)
  if not pending:
    return
  files = "\n".join(f"  - {path}" for path in pending)
  raise RuntimeError(
    "Driving models were not downloaded (git-lfs pointer files).\n"
    f"{files}\n"
    "Connect to the internet and reboot, or run: tools/lfs.sh pull",
  )


def online() -> bool:
  try:
    socket.create_connection((LFS_HOST, 443), timeout=5).close()
    return True
  except OSError:
    return False


def fetch_lfs_files(spinner: Spinner, basedir: str = BASEDIR) -> bool:
  """Download the LFS files a branch switch left as pointers. Returns whether any were fetched.

  An updater that only knows stock git-lfs checks this branch out without them and reports success:
  .lfsconfig excludes every stock download, the files are only in the bucket lfs.py reads.
  """
  lfs = os.path.join(basedir, "tools/lfs.sh")
  if not os.path.isfile(lfs) or not lfs_pointers(basedir):
    return False

  spinner.update("finishing update")
  online_failures = 0
  while True:
    pull = subprocess.run([lfs, "pull", "--exclude", LFS_FETCH_EXCLUDE], cwd=basedir, stdout=subprocess.PIPE, stderr=subprocess.STDOUT)
    if pull.returncode == 0:
      return True

    output = pull.stdout.decode('utf8', 'replace')
    print(output)

    # keep waiting for a connection, but report a download that keeps failing with one
    online_failures = online_failures + 1 if online() else 0
    if online_failures >= LFS_MAX_ONLINE_FAILURES:
      raise RuntimeError(output)
    spinner.update("finishing update" if online_failures else "waiting for internet to finish update")
    time.sleep(LFS_RETRY_DELAY)


def fail(spinner: Spinner, title: str, error_s: str) -> NoReturn:
  spinner.close()
  if not os.getenv("CI"):
    with TextWindow(f"{title}\n \n{error_s}") as t:
      t.wait_for_exit()
  sys.exit(1)


def build() -> None:
  spinner = Spinner()
  spinner.update_progress(0, 100)

  HARDWARE.set_power_save(False)
  if AGNOS:
    os.sched_setaffinity(0, range(8))  # ensure we can use the isolcpus cores

    try:
      if fetch_lfs_files(spinner):
        # its own assets may have been pointers too
        spinner.close()
        spinner = Spinner()
        spinner.update_progress(0, 100)
    except RuntimeError as e:
      fail(spinner, "openpilot failed to download files", str(e))

  try:
    ensure_build_onnx_models()
  except RuntimeError as e:
    fail(spinner, "openpilot failed to download files", str(e))

  # building with all cores can result in using too much memory, so retry serially
  compile_output: list[bytes] = []
  for parallelism in ([], ["-j4"], ["-j1"]):
    compile_output.clear()
    with subprocess.Popen(["scons", *parallelism], cwd=BASEDIR, env={**os.environ, "PWD": BASEDIR}, stderr=subprocess.PIPE) as scons:
      assert scons.stderr is not None

      # Read progress from stderr and update spinner
      while scons.poll() is None:
        try:
          line = scons.stderr.readline()
          if line is None:
            continue
          line = line.rstrip()

          prefix = b'progress: '
          if line.startswith(prefix):
            progress = float(line[len(prefix):])
            spinner.update_progress(100 * min(1., progress / 100.), 100.)
          elif len(line):
            compile_output.append(line)
            print(line.decode('utf8', 'replace'))
        except Exception:
          pass

      # Drain and close the pipe before retrying or returning.
      for line in scons.stderr.read().split(b'\n'):
        line = line.rstrip()
        if len(line):
          compile_output.append(line)

    if scons.returncode == 0:
      break

  os.sync()

  if scons.returncode != 0:
    fail(spinner, "openpilot failed to build", b"\n".join(compile_output).decode('utf8', 'replace'))

if __name__ == "__main__":
  build()
