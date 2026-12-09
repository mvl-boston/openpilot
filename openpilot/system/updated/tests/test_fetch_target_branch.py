import os
import subprocess
import tempfile
import unittest
from unittest import mock

from openpilot.system.updated.branch_switch_compat import fetch_target_branch


def git(cwd: str, *args: str) -> str:
  cmd = ["git", "-c", "user.name=test", "-c", "user.email=test@test", "-c", "commit.gpgsign=false",
         "-c", "protocol.file.allow=always", *args]
  return subprocess.check_output(cmd, cwd=cwd, stderr=subprocess.STDOUT, encoding="utf8").strip()


class TestFetchTargetBranch(unittest.TestCase):
  """A target branch whose history pins a submodule commit that was never
  published, while its tip pins a published one."""

  def setUp(self):
    self.tmp = tempfile.TemporaryDirectory()
    self.addCleanup(self.tmp.cleanup)
    root = self.tmp.name
    self.sub_remote = os.path.join(root, "sub_remote")
    self.remote = os.path.join(root, "remote")
    self.device = os.path.join(root, "device")

    git(root, "init", "-q", "-b", "master", self.sub_remote)
    git(self.sub_remote, "commit", "-q", "--allow-empty", "-m", "base")
    git(self.sub_remote, "config", "receive.denyCurrentBranch", "ignore")

    git(root, "init", "-q", "-b", "installed", self.remote)
    git(self.remote, "submodule", "add", "-q", self.sub_remote, "sub")
    git(self.remote, "commit", "-q", "-m", "installed")
    git(root, "clone", "-q", "--recurse-submodules", "-b", "installed", self.remote, self.device)

    sub = os.path.join(self.remote, "sub")
    git(self.remote, "checkout", "-q", "-b", "target")
    git(sub, "commit", "-q", "--allow-empty", "-m", "never pushed")
    git(self.remote, "commit", "-q", "-am", "pin unpublished submodule commit")
    git(sub, "reset", "-q", "--hard", "HEAD~1")
    git(sub, "commit", "-q", "--allow-empty", "-m", "published")
    git(sub, "push", "-q", "origin", "HEAD:master")
    self.published = git(sub, "rev-parse", "HEAD")
    git(self.remote, "commit", "-q", "-am", "pin published submodule commit")

    env = {"GIT_CONFIG_COUNT": "1", "GIT_CONFIG_KEY_0": "protocol.file.allow", "GIT_CONFIG_VALUE_0": "always"}
    patcher = mock.patch.dict(os.environ, env)
    patcher.start()
    self.addCleanup(patcher.stop)

  def test_plain_fetch_fails_on_unpublished_pin(self):
    with self.assertRaises(subprocess.CalledProcessError) as cm:
      git(self.device, "fetch", "origin", "target")
    self.assertIn("Errors during submodule fetch", cm.exception.output)

  def test_fetch_and_submodule_update(self):
    fetch_target_branch(self.device, "target")
    git(self.device, "checkout", "-q", "--force", "--no-recurse-submodules", "-B", "target", "FETCH_HEAD")
    git(self.device, "submodule", "update", "--init", "--recursive")
    self.assertEqual(git(os.path.join(self.device, "sub"), "rev-parse", "HEAD"), self.published)


if __name__ == "__main__":
  unittest.main()
