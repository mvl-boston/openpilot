#!/usr/bin/env python3
import sys
import os
import subprocess

# NOTE: Do NOT import anything here that needs be built (e.g. params)
from openpilot.common.basedir import BASEDIR
from openpilot.common.spinner import Spinner
from openpilot.common.text_window import TextWindow
from openpilot.common.hardware import HARDWARE, AGNOS

LFS_POINTER_PREFIX = b"version https://git-lfs.github.com/spec/v1"
BUILD_ONNX_MODELS = (
  "openpilot/selfdrive/modeld/models/dmonitoring_model.onnx",
  "openpilot/selfdrive/modeld/models/driving_supercombo.onnx",
)


def _is_lfs_pointer(path: str) -> bool:
  try:
    with open(path, "rb") as f:
      return f.read(len(LFS_POINTER_PREFIX)) == LFS_POINTER_PREFIX
  except OSError:
    return False


def ensure_lfs_models() -> None:
  """Materialize ONNX weights when the tree still has git-lfs pointer files."""
  pointers = [rel for rel in BUILD_ONNX_MODELS if os.path.isfile(p := os.path.join(BASEDIR, rel)) and _is_lfs_pointer(p)]
  if not pointers:
    return

  lfs = os.path.join(BASEDIR, "tools/lfs.sh")
  cmd = [lfs, "pull"] if os.path.isfile(lfs) else ["git", "lfs", "pull"]
  subprocess.check_call(cmd, cwd=BASEDIR)

  unresolved = [rel for rel in pointers if _is_lfs_pointer(os.path.join(BASEDIR, rel))]
  if unresolved:
    files = "\n".join(f"  - {path}" for path in unresolved)
    raise RuntimeError(f"git-lfs models are still pointer files after pull:\n{files}\nRun: tools/lfs.sh pull")


def build() -> None:
  spinner = Spinner()
  spinner.update_progress(0, 100)

  HARDWARE.set_power_save(False)
  if AGNOS:
    os.sched_setaffinity(0, range(8))  # ensure we can use the isolcpus cores

  ensure_lfs_models()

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
    # Build failed log errors
    error_s = b"\n".join(compile_output).decode('utf8', 'replace')

    # Show TextWindow
    spinner.close()
    if not os.getenv("CI"):
      with TextWindow("openpilot failed to build\n \n" + error_s) as t:
        t.wait_for_exit()
    sys.exit(1)

if __name__ == "__main__":
  build()
