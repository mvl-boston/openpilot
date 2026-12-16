import datetime
import socket
import ssl
import time
from pathlib import Path

MIN_DATE = datetime.datetime(year=2025, month=2, day=21)
MAX_DATE = datetime.datetime(year=2035, month=1, day=1)

UPDATE_TLS_HOST = "github.com"
_TLS_CHECK_INTERVAL_SEC = 30.0
_last_tls_check: tuple[float, bool] | None = None


def min_date():
  # on systemd systems, the default time is the systemd build time
  systemd_path = Path("/lib/systemd/systemd")
  if systemd_path.exists():
    d = datetime.datetime.fromtimestamp(systemd_path.stat().st_mtime)
    return max(MIN_DATE, d + datetime.timedelta(days=1))
  return MIN_DATE


def system_time_valid():
  return min_date() < datetime.datetime.now() < MAX_DATE


def is_tls_clock_skew_error(message: str) -> bool:
  msg = message.lower()
  return (
    "certificate is not yet valid" in msg
    or "certificate has expired" in msg
  )


def update_https_time_ready(host: str = UPDATE_TLS_HOST, port: int = 443) -> bool:
  """True when the device clock is far enough ahead for git's HTTPS cert checks."""
  global _last_tls_check

  if not system_time_valid():
    return False

  now = time.monotonic()
  if _last_tls_check is not None and now - _last_tls_check[0] < _TLS_CHECK_INTERVAL_SEC:
    return _last_tls_check[1]

  ready = False
  try:
    ctx = ssl.create_default_context()
    with socket.create_connection((host, port), timeout=10) as sock:
      with ctx.wrap_socket(sock, server_hostname=host):
        ready = True
  except ssl.SSLError as e:
    ready = not is_tls_clock_skew_error(str(e))
  except OSError:
    # No connectivity yet; don't treat as a clock problem here.
    ready = True

  _last_tls_check = (now, ready)
  return ready
