import unittest

from opendbc.car.interfaces import ACCEL_MAX
from openpilot.common.parameterized import parameterized
from openpilot.common.realtime import DT_MDL
from openpilot.selfdrive.controls.lib.longitudinal_planner import A_CRUISE_MAX_BP, A_CRUISE_MAX_VALS, get_cruise_accel, get_max_accel

# Planner uses v_cruise in m/s (converted from km/h on the car side).
V_CRUISE = 35.0
SETTLE_SECONDS = 8.0


def settle_cruise_accel(e2e, v_ego, v_cruise=V_CRUISE):
  a_cruise = 0.0
  a_target = 0.0
  steps = int(SETTLE_SECONDS / DT_MDL)
  for _ in range(steps):
    a_cruise = get_cruise_accel(e2e, v_cruise, v_ego, a_cruise, a_target, DT_MDL)
  return a_cruise


class TestCruiseAccel(unittest.TestCase):
  @parameterized.expand(list(zip(A_CRUISE_MAX_BP, A_CRUISE_MAX_VALS, strict=True)))
  def test_max_accel_breakpoints(self, v_ego, max_accel):
    assert abs(get_max_accel(v_ego) - max_accel) < 1e-9

  @parameterized.expand([(v_ego,) for v_ego in (0.0, 5.0, 10.0, 17.5, 25.0, 32.5, 40.0)])
  def test_chill_mode_never_exceeds_comfort_cap(self, v_ego):
    assert settle_cruise_accel(False, v_ego) <= get_max_accel(v_ego) + 1e-5

  def test_experimental_mode_allows_stronger_cruise_target(self):
    v_ego = 20.0
    chill = settle_cruise_accel(False, v_ego)
    experimental = settle_cruise_accel(True, v_ego)
    assert experimental > chill + 0.05
    assert experimental <= ACCEL_MAX + 1e-5

  def test_limit_applied_gradually(self):
    # Switching Experimental Mode off mid-acceleration must not step the target down instantly.
    v_ego = 20.0
    a_cruise = settle_cruise_accel(True, v_ego)
    a_next = get_cruise_accel(False, V_CRUISE, v_ego, a_cruise, a_cruise, DT_MDL)
    assert get_max_accel(v_ego) < a_next < a_cruise
