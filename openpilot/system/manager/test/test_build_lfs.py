#!/usr/bin/env python3
import os
import tempfile
import unittest

from openpilot.common.basedir import BASEDIR
from openpilot.system.manager import build as manager_build


class TestBuildLfs(unittest.TestCase):
  def test_is_lfs_pointer(self):
    with tempfile.NamedTemporaryFile(delete=False) as tmp:
      tmp.write(b"version https://git-lfs.github.com/spec/v1\noid sha256:0\nsize 0\n")
      pointer_path = tmp.name
    try:
      self.assertTrue(manager_build._is_lfs_pointer(pointer_path))
    finally:
      os.unlink(pointer_path)

    onnx = os.path.join(BASEDIR, "openpilot/selfdrive/modeld/models/driving_supercombo.onnx")
    if os.path.isfile(onnx) and os.path.getsize(onnx) > 1024:
      self.assertFalse(manager_build._is_lfs_pointer(onnx))


if __name__ == "__main__":
  unittest.main()