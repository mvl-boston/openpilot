import unittest
from unittest import mock

from openpilot.common import time_helpers


class TestTimeHelpers(unittest.TestCase):
  def test_is_tls_clock_skew_error(self):
    self.assertTrue(time_helpers.is_tls_clock_skew_error("certificate is not yet valid"))
    self.assertTrue(time_helpers.is_tls_clock_skew_error("CERTIFICATE HAS EXPIRED"))
    self.assertFalse(time_helpers.is_tls_clock_skew_error("connection refused"))

  @mock.patch("openpilot.common.time_helpers.system_time_valid", return_value=False)
  def test_update_https_time_ready_requires_system_time(self, _mock_valid):
    self.assertFalse(time_helpers.update_https_time_ready())

  @mock.patch("openpilot.common.time_helpers.socket.create_connection", side_effect=OSError("offline"))
  @mock.patch("openpilot.common.time_helpers.system_time_valid", return_value=True)
  def test_update_https_time_ready_ignores_connect_errors(self, _mock_valid, _mock_conn):
    time_helpers._last_tls_check = None
    self.assertTrue(time_helpers.update_https_time_ready())

  @mock.patch("openpilot.common.time_helpers.socket.create_connection")
  @mock.patch("openpilot.common.time_helpers.system_time_valid", return_value=True)
  def test_update_https_time_ready_detects_clock_skew(self, _mock_valid, mock_conn):
    time_helpers._last_tls_check = None

    class FakeSSLSocket:
      def __enter__(self):
        return self

      def __exit__(self, *args):
        return False

    class FakeSSLContext:
      def wrap_socket(self, sock, server_hostname=None):
        raise time_helpers.ssl.SSLError("certificate is not yet valid")

    sock = mock.Mock()
    mock_conn.return_value.__enter__ = mock.Mock(return_value=sock)
    mock_conn.return_value.__exit__ = mock.Mock(return_value=False)

    with mock.patch("openpilot.common.time_helpers.ssl.create_default_context", return_value=FakeSSLContext()):
      self.assertFalse(time_helpers.update_https_time_ready())


if __name__ == "__main__":
  unittest.main()
