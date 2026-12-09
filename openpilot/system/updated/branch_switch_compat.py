"""Patch legacy target checkouts when the updater downgrades across AGNOS.

The running updater flashes the target's (older) AGNOS in the background and
launch_chffrplus.sh verifies and reboots into it before handing over to the
target tree. If the device nevertheless boots the legacy tree on the newer
AGNOS (verify failed, flash interrupted, manual swap), these patches let the
legacy tree start its own updater instead of dying on the boot logo:

- pyserial shim: AGNOS 19.x dropped pyserial but legacy trees and their
  prebuilt updater zipapp still `import serial`
- lazy casync import in agnos.py so `--verify` works without casync deps
- `--swap` loop in launch so an updater UI exit without reboot still swaps,
  with the OS updater (/usr/comma/updater) as fallback when the bundled UI
  can't start (raylib in AGNOS 20.4+ is incompatible with legacy UIs), and
  a wait after `reboot` so nothing flashes over the just-activated slot
- comma/agnos.json symlink for updaters that look at the newer path

Independent of AGNOS, reset_foreign_lfs_filter() drops the repo-local LFS
filter of upstream's lfs.py client before checking out a branch without it,
and fetch_target_branch() fetches a branch without its submodule history.
"""
import os
import shutil
import subprocess
from pathlib import Path

from openpilot.common.basedir import BASEDIR
from openpilot.common.swaglog import cloudlog
from openpilot.common.hardware import AGNOS, HARDWARE

COMPAT_DATA = Path(__file__).resolve().parent / "branch_switch_compat_data"
MARKER = "openpilot branch-switch-compat"

LEGACY_LAUNCH_OLD = """    if $AGNOS_PY --verify $MANIFEST; then
      sudo reboot
    fi
    $DIR/system/hardware/tici/updater $AGNOS_PY $MANIFEST"""

LEGACY_LAUNCH_NEW = f"""    # {MARKER} (injected by the updater of the previous branch)
    if ! python3 -c "import serial" 2> /dev/null; then
      export PYTHONPATH="$DIR/system/hardware/tici/pyserial_compat${{PYTHONPATH:+:$PYTHONPATH}}"
    fi
    if $AGNOS_PY --verify $MANIFEST; then
      sudo reboot
      # reboot returns immediately; never flash over the slot that was just activated
      sleep 300
    fi
    while true; do
      # the bundled updater can't draw on an AGNOS with an incompatible raylib; the OS ships a matching one
      $DIR/system/hardware/tici/updater $AGNOS_PY $MANIFEST || \\
        {{ [ -x /usr/comma/updater ] && /usr/comma/updater $AGNOS_PY $MANIFEST; }}
      if $AGNOS_PY --swap $MANIFEST; then
        sudo reboot
        sleep 300
      fi
    done"""

CASNYC_MODULE_IMPORT = "import openpilot.system.updated.casync.casync as casync\n"
CASNYC_LAZY_PREFIX = """  # openpilot branch-switch-compat: lazy casync import
  import openpilot.system.updated.casync.casync as casync

"""


def agnos_version_tuple(version: str) -> tuple[int, ...]:
  return tuple(int(part) for part in version.split("."))


def is_agnos_downgrade(current: str, target: str) -> bool:
  return agnos_version_tuple(target) < agnos_version_tuple(current)


def get_target_agnos_version(basedir: str) -> str:
  return subprocess.check_output(
    ["bash", "-c", r"unset AGNOS_VERSION && source launch_env.sh && echo -n $AGNOS_VERSION"],
    cwd=basedir,
    stderr=subprocess.STDOUT,
    encoding="utf8",
  ).strip()


def is_legacy_layout(basedir: str) -> bool:
  return os.path.isfile(os.path.join(basedir, "system", "manager", "manager.py"))


def apply_branch_switch_compat(basedir: str) -> None:
  if not AGNOS:
    return

  # best effort: a failed patch must not block the update itself
  try:
    cur_version = HARDWARE.get_os_version()
    target_version = get_target_agnos_version(basedir)
    if not is_agnos_downgrade(cur_version, target_version):
      return

    if not is_legacy_layout(basedir):
      cloudlog.warning(f"{MARKER}: AGNOS downgrade to {target_version} but unrecognized layout under {basedir}")
      return

    cloudlog.info(f"Applying {MARKER} patches under {basedir} ({cur_version} -> {target_version})")
    patch_legacy_tree(basedir)
  except Exception:
    cloudlog.exception(f"{MARKER}: failed to patch {basedir}")


def patch_legacy_tree(basedir: str) -> None:
  _install_legacy_pyserial_shim(basedir)
  _ensure_comma_agnos_symlink(basedir)
  _patch_legacy_agnos_lazy_casync(basedir)
  _patch_legacy_launch(basedir)


def _source_serial_py() -> str:
  for rel in ("openpilot/common/serial.py", "common/serial.py"):
    path = os.path.join(BASEDIR, rel)
    if os.path.isfile(path):
      return path
  raise FileNotFoundError(f"{MARKER}: no serial.py in running checkout ({BASEDIR})")


def _install_legacy_pyserial_shim(basedir: str) -> None:
  common_serial = os.path.join(basedir, "common", "serial.py")
  if not os.path.isfile(common_serial):
    os.makedirs(os.path.dirname(common_serial), exist_ok=True)
    shutil.copy2(_source_serial_py(), common_serial)

  dest = os.path.join(basedir, "system", "hardware", "tici", "pyserial_compat")
  if not os.path.isdir(dest):
    shutil.copytree(COMPAT_DATA / "legacy_pyserial_compat", dest)


def _ensure_comma_agnos_symlink(basedir: str) -> None:
  tici_manifest = os.path.join(basedir, "system", "hardware", "tici", "agnos.json")
  comma_manifest = os.path.join(basedir, "system", "hardware", "comma", "agnos.json")
  if os.path.isfile(tici_manifest) and not os.path.exists(comma_manifest):
    os.makedirs(os.path.dirname(comma_manifest), exist_ok=True)
    os.symlink("../tici/agnos.json", comma_manifest)


def _patch_legacy_agnos_lazy_casync(basedir: str) -> None:
  agnos_py = os.path.join(basedir, "system", "hardware", "tici", "agnos.py")
  if not os.path.isfile(agnos_py):
    return

  text = Path(agnos_py).read_text()
  if MARKER in text or CASNYC_MODULE_IMPORT not in text:
    return

  text = text.replace(CASNYC_MODULE_IMPORT, "\n", 1)
  if "def extract_casync_image" not in text:
    return

  text = text.replace(
    "def extract_casync_image(target_slot_number: int, partition: dict, cloudlog):\n  path = get_partition_path",
    "def extract_casync_image(target_slot_number: int, partition: dict, cloudlog):\n" + CASNYC_LAZY_PREFIX + "  path = get_partition_path",
    1,
  )
  Path(agnos_py).write_text(text)


def _patch_legacy_launch(basedir: str) -> None:
  launch = os.path.join(basedir, "launch_chffrplus.sh")
  if not os.path.isfile(launch):
    return

  text = Path(launch).read_text()
  if MARKER in text:
    return
  if LEGACY_LAUNCH_OLD not in text:
    if "while true; do" in text and "--swap" in text:
      return
    cloudlog.warning(f"{MARKER}: legacy launch pattern not found in {launch}")
    return

  Path(launch).write_text(text.replace(LEGACY_LAUNCH_OLD, LEGACY_LAUNCH_NEW, 1))


def _git(cmd: list[str], cwd: str) -> str:
  return subprocess.check_output(["git", *cmd], cwd=cwd, stderr=subprocess.STDOUT, encoding="utf8").strip()


def fetch_target_branch(cwd: str, branch: str) -> str:
  """A plain fetch also fetches every submodule commit pinned anywhere in the
  newly fetched history and fails if one of them is gone from its remote
  (unpublished, force-pushed or deleted branch), even when the branch tip only
  pins published commits. Only the tip's pins are needed, and
  `git submodule update` fetches those after the checkout."""
  return subprocess.check_output(["git", "fetch", "--no-recurse-submodules", "origin", branch],
                                 cwd=cwd, stderr=subprocess.STDOUT, encoding="utf8")


def reset_foreign_lfs_filter(cwd: str, target: str = "FETCH_HEAD") -> bool:
  """Upstream branches install their own LFS client as a repo-local filter
  (.git/lfs.py). It outlives a switch to a branch that doesn't ship it and
  shadows the stock git-lfs filter from the global config. That client only
  knows the upstream object store and leaves pointer files behind for all
  other objects without failing the checkout, so drop it before checking out
  a target that doesn't ship lfs.py."""
  try:
    try:
      process = _git(["config", "--local", "--get", "filter.lfs.process"], cwd)
    except subprocess.CalledProcessError:
      return False
    if "lfs.py" not in process:
      return False

    try:
      _git(["cat-file", "-e", f"{target}:lfs.py"], cwd)
      return False  # target ships the client the filter points at
    except subprocess.CalledProcessError:
      pass

    cloudlog.warning(f"{MARKER}: removing stale local LFS filter: {process}")
    _git(["config", "--local", "--remove-section", "filter.lfs"], cwd)
    return True
  except Exception:
    cloudlog.exception(f"{MARKER}: failed to reset LFS filter in {cwd}")
    return False
