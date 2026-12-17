#!/usr/bin/env python3
import fnmatch
import os
import socket
import subprocess
import sys
import time
from typing import NoReturn

# NOTE: Do NOT import anything here that needs be built (e.g. params)
from openpilot.common.basedir import BASEDIR
from openpilot.common.scons_cache import purge_zero_byte_artifacts
from openpilot.common.spinner import Spinner
from openpilot.common.text_window import TextWindow
from openpilot.common.hardware import HARDWARE, AGNOS

SCONS_CACHE_DIR = "/data/scons_cache" if AGNOS else "/tmp/scons_cache"

LFS_POINTER_PREFIX = b"version https://git-lfs.github.com/spec/v1\n"
# only runs on an external GPU and is too big to wait for at boot, updated fetches it with the next update
LFS_FETCH_EXCLUDE = "openpilot/selfdrive/modeld/models/big_*"
LFS_HOST = "huggingface.co"
LFS_RETRY_DELAY = 5.
LFS_MAX_ONLINE_FAILURES = 20


def lfs_pointers(basedir: str = BASEDIR) -> list[str]:
  """LFS files whose contents were never downloaded."""
  try:
    tracked = subprocess.check_output(["git", "ls-files", "-z", ":(attr:filter=lfs)"], cwd=basedir, stderr=subprocess.DEVNULL)
  except (OSError, subprocess.CalledProcessError):
    return []

  pointers = []
  for name in filter(None, tracked.decode(errors="surrogateescape").split("\0")):
    path = os.path.join(basedir, name)
    try:
      if fnmatch.fnmatchcase(name, LFS_FETCH_EXCLUDE) or os.path.islink(path) or os.path.getsize(path) > 1024:
        continue
      with open(path, "rb") as f:
        if f.read(len(LFS_POINTER_PREFIX)) == LFS_POINTER_PREFIX:
          pointers.append(name)
    except OSError:
      continue
  return pointers


def online() -> bool:
  try:
    socket.create_connection((LFS_HOST, 443), timeout=5).close()
    return True
  except OSError:
    return False


def fetch_lfs_files(spinner: Spinner, basedir: str = BASEDIR) -> bool:
  """Download LFS files a branch switch left as pointers. Returns whether any were fetched.

  Many older fork updaters check this branch out with the LFS filter disabled and never
  run tools/lfs.sh pull, so the update can succeed with pointer files still on disk.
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


def _looks_like_link_failure(compile_output: list[bytes]) -> bool:
  text = b"\n".join(compile_output)
  return b"undefined reference" in text or b"collect2: error" in text


def _run_scons(args: list[str], spinner: Spinner, compile_output: list[bytes]) -> int:
  compile_output.clear()
  with subprocess.Popen(["scons", *args], cwd=BASEDIR, env={**os.environ, "PWD": BASEDIR}, stderr=subprocess.PIPE) as scons:
    assert scons.stderr is not None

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

    for line in scons.stderr.read().split(b'\n'):
      line = line.rstrip()
      if len(line):
        compile_output.append(line)

  return scons.returncode


def build() -> None:
  spinner = Spinner()
  spinner.update_progress(0, 100)

  HARDWARE.set_power_save(False)
  if AGNOS:
    os.sched_setaffinity(0, range(8))  # ensure we can use the isolcpus cores

    try:
      if fetch_lfs_files(spinner):
        spinner.close()
        spinner = Spinner()
        spinner.update_progress(0, 100)
    except RuntimeError as e:
      fail(spinner, "openpilot failed to download files", str(e))

  compile_output: list[bytes] = []
  returncode = 1
  for parallelism in ([], ["-j4"], ["-j1"]):
    returncode = _run_scons(parallelism, spinner, compile_output)
    if returncode == 0:
      break

  if returncode != 0 and _looks_like_link_failure(compile_output):
    removed = purge_zero_byte_artifacts(BASEDIR, SCONS_CACHE_DIR)
    if removed:
      print(f"removed {removed} zero-byte build artifacts, retrying build")
      returncode = _run_scons(["-j4"], spinner, compile_output)

  os.sync()

  if returncode != 0:
    fail(spinner, "openpilot failed to build", b"\n".join(compile_output).decode('utf8', 'replace'))

if __name__ == "__main__":
  build()
