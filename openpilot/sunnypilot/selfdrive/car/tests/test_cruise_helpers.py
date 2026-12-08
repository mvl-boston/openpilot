import unittest
from unittest.mock import MagicMock, patch

from openpilot.cereal import custom
from opendbc.car.structs import car
from openpilot.sunnypilot.selfdrive.car.cruise_helpers import CruiseHelper, DISTANCE_LONG_PRESS

EventNameSP = custom.OnroadEventSP.EventName


class TestCruiseHelperExperimentalMode(unittest.TestCase):
  def setUp(self):
    self.cp = MagicMock()
    self.cp.openpilotLongitudinalControl = True
    self.helper = CruiseHelper(self.cp)
    self.events = MagicMock()

  def _cs(self, pressed: bool, cruise_available: bool = True):
    cs = MagicMock()
    cs.cruiseState.available = cruise_available
    ev = MagicMock()
    ev.type.raw = car.CarState.ButtonEvent.Type.gapAdjustCruise
    ev.pressed = pressed
    cs.buttonEvents = [ev]
    return cs

  def _hold_frames(self, n: int):
    for i in range(n):
      pressed = i < n - 1
      CruiseHelper.update(self.helper, self._cs(pressed), self.events, experimental_mode=False)

  @patch("openpilot.sunnypilot.selfdrive.car.cruise_helpers.Params")
  def test_distance_hold_requires_confirmation_to_enable(self, params_cls):
    params = params_cls.return_value
    params.get_bool.return_value = False

    self._hold_frames(DISTANCE_LONG_PRESS)

    params.put_bool.assert_not_called()
    self.events.add.assert_not_called()

  @patch("openpilot.sunnypilot.selfdrive.car.cruise_helpers.Params")
  def test_distance_hold_toggles_when_confirmed(self, params_cls):
    params = params_cls.return_value

    def get_bool(key):
      return key == "ExperimentalModeConfirmed"

    params.get_bool.side_effect = get_bool

    self._hold_frames(DISTANCE_LONG_PRESS)

    params.put_bool.assert_called_once_with("ExperimentalMode", True)
    self.events.add.assert_called_once_with(EventNameSP.experimentalModeSwitched)


if __name__ == "__main__":
  unittest.main()