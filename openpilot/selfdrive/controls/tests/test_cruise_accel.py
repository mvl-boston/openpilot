import unittest

from opendbc.car.honda.interface import CarInterface
from opendbc.car.honda.values import CAR
from opendbc.car.interfaces import ACCEL_MAX
from openpilot.common.parameterized import parameterized
from openpilot.common.realtime import DT_MDL
from openpilot.selfdrive.controls.lib.longitudinal_planner import (
  A_CRUISE_MAX_BP, A_CRUISE_MAX_VALS, A_CRUISE_MIN,
  get_cruise_accel_v0112, get_cruise_accel_v10, get_max_accel,
)

V_CRUISE = 35.0
SETTLE_SECONDS = 8.0
_HONDA_CP = CarInterface.get_non_essential_params(CAR.HONDA_CIVIC)


def settle_cruise_v0112(v_ego, v_cruise=V_CRUISE):
  a_cruise = 0.0
  steps = int(SETTLE_SECONDS / DT_MDL)
  for _ in range(steps):
    a_cruise = get_cruise_accel_v0112(False, v_cruise, v_ego, a_cruise, 0.0, _HONDA_CP,
                                      DT_MDL, ACCEL_MAX, allow_throttle=True)
  return a_cruise


def settle_cruise_v10(v_ego, v_cruise=V_CRUISE, a_target=0.0):
  a_cruise = 0.0
  steps = int(SETTLE_SECONDS / DT_MDL)
  for _ in range(steps):
    a_cruise = get_cruise_accel_v10(v_cruise, v_ego, a_cruise, a_target, DT_MDL)
  return a_cruise


class TestCruiseAccel(unittest.TestCase):
  @parameterized.expand(list(zip(A_CRUISE_MAX_BP, A_CRUISE_MAX_VALS, strict=True)))
  def test_max_accel_breakpoints(self, v_ego, max_accel):
    assert abs(get_max_accel(v_ego) - max_accel) < 1e-9

  @parameterized.expand([(v_ego,) for v_ego in (0.0, 5.0, 10.0, 17.5, 25.0, 32.5, 40.0)])
  def test_v0112_cruise_never_exceeds_comfort_cap(self, v_ego):
    assert settle_cruise_v0112(v_ego) <= get_max_accel(v_ego) + 1e-5

  def test_v10_allows_stronger_cruise_than_v0112(self):
    v_ego = 20.0
    chill = settle_cruise_v0112(v_ego)
    experimental = settle_cruise_v10(v_ego, a_target=chill)
    assert experimental > chill + 0.05
    assert experimental <= ACCEL_MAX + 1e-5

  def test_v0112_jerk_limits_cruise_step(self):
    v_ego = 20.0
    a_cruise = settle_cruise_v10(v_ego)
    a_next = get_cruise_accel_v0112(False, V_CRUISE, v_ego, a_cruise, 0.0, _HONDA_CP,
                                    DT_MDL, ACCEL_MAX, allow_throttle=True)
    assert get_max_accel(v_ego) < a_next < a_cruise

  def test_v10_jerk_limits_follow_prev_target(self):
    v_ego = 20.0
    a_cruise = settle_cruise_v10(v_ego, a_target=-0.5)
    a_next = get_cruise_accel_v10(V_CRUISE, v_ego, a_cruise, -2.0, DT_MDL, a_min=A_CRUISE_MIN)
    assert a_next > a_cruise - 2.0
    assert a_next <= ACCEL_MAX
