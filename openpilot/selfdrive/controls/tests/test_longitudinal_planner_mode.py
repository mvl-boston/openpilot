import unittest

from opendbc.car.honda.interface import CarInterface
from opendbc.car.honda.values import CAR
from opendbc.car.structs import car
from openpilot.cereal import log
from openpilot.selfdrive.controls.lib.longcontrol import LongCtrlState
from openpilot.selfdrive.controls.lib.longitudinal_planner import LongitudinalPlanner
from openpilot.selfdrive.modeld.constants import ModelConstants


def _init_model_v2() -> log.ModelDataV2:
  model = log.ModelDataV2()
  model.action.desiredAcceleration = 0.0
  model.action.shouldStop = False
  model.meta.disengagePredictions.gasPressProbs = [0.0, 1.0]
  n = len(ModelConstants.LEAD_T_OFFSETS)
  for i, lead in enumerate(model.init('leadsV3', n)):
    lead.prob = 0.0
    lead.probTime = ModelConstants.LEAD_T_OFFSETS[i]
    lead.t = ModelConstants.LEAD_T_IDXS
    lead.x = [200.0] * len(ModelConstants.LEAD_T_IDXS)
    lead.v = [20.0] * len(ModelConstants.LEAD_T_IDXS)
    lead.a = [0.0] * len(ModelConstants.LEAD_T_IDXS)
  return model


def _sm(experimental: bool, v_ego: float = 20.0):
  model = _init_model_v2()
  ss = log.SelfdriveState(enabled=True)
  ss.deprecated.experimentalMode = experimental
  return {
    'radarState': log.RadarState(),
    'modelV2': model,
    'carState': car.CarState(vEgo=v_ego, vCruise=50.0, aEgo=0.0, standstill=False),
    'controlsState': log.ControlsState(longControlState=LongCtrlState.pid),
    'selfdriveState': ss,
    'vehicleParameters': log.VehicleParameters(),
  }


class TestLongitudinalPlannerMode(unittest.TestCase):
  def test_experimental_toggle_resets_mode_specific_state(self):
    CP = CarInterface.get_non_essential_params(CAR.HONDA_CIVIC)
    planner = LongitudinalPlanner(CP, init_v=20.0)

    planner.update(_sm(False))
    planner.curve_speed.accel_offset = -0.3
    planner.accel_boost_v10.bias_filter.x = 0.2
    planner.accel_boost_v0112.total_boost = 0.1

    planner.update(_sm(True))
    self.assertEqual(planner.curve_speed.accel_offset, 0.0)
    self.assertEqual(planner.accel_boost_v10.bias_filter.x, 0.0)
    self.assertEqual(planner.accel_boost_v0112.total_boost, 0.1)

    planner.accel_boost_v0112.total_boost = 0.15
    planner.update(_sm(False))
    self.assertEqual(planner.accel_boost_v0112.total_boost, 0.0)
