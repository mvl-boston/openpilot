import unittest
from unittest.mock import MagicMock, patch

from openpilot.cereal import custom
from opendbc.car.structs import car
from openpilot.sunnypilot.selfdrive.car.cruise_helpers import CruiseHelper, DISTANCE_LONG_PRESS

EventNameSP = custom.OnroadEventSP.EventName


class TestCruiseHelperExperimentalMode(unittest.TestCase):
  def setUp(self):
    patcher = patch("openpilot.sunnypilot.selfdrive.car.cruise_helpers.Params")
    self.params = patcher.start().return_value
    self.addCleanup(patcher.stop)
    self.confirmed = True
    self.params.get_bool.side_effect = lambda key: key == "ExperimentalModeConfirmed" and self.confirmed

    self.cp = MagicMock()
    self.cp.openpilotLongitudinalControl = True
    self.helper = CruiseHelper(self.cp)
    self.events = MagicMock()

  def _update(self, pressed: bool | None = None, experimental_mode: bool = False, cruise_available: bool = True):
    cs = MagicMock()
    cs.cruiseState.available = cruise_available
    cs.buttonEvents = []
    if pressed is not None:
      ev = MagicMock()
      ev.type.raw = car.CarState.ButtonEvent.Type.gapAdjustCruise
      ev.pressed = pressed
      cs.buttonEvents = [ev]
    CruiseHelper.update(self.helper, cs, self.events, experimental_mode)

  def _hold(self, frames: int, **kwargs):
    # button events are edges: one press, then frames without events while it is held
    self._update(True, **kwargs)
    for _ in range(frames):
      self._update(**kwargs)

  def test_distance_hold_requires_confirmation_to_enable(self):
    self.confirmed = False

    self._hold(DISTANCE_LONG_PRESS)

    self.params.put_bool.assert_not_called()
    self.events.add.assert_not_called()
    # the hold was consumed, so releasing the button must not also change the personality
    assert self.helper.experimental_mode_switched

  def test_distance_hold_enables_when_confirmed(self):
    self._hold(DISTANCE_LONG_PRESS)

    self.params.put_bool.assert_called_once_with("ExperimentalMode", True)
    self.events.add.assert_called_once_with(EventNameSP.experimentalModeSwitched)
    assert self.helper.experimental_mode_switched

  def test_distance_hold_disables_without_confirmation(self):
    self.confirmed = False

    self._hold(DISTANCE_LONG_PRESS, experimental_mode=True)

    self.params.put_bool.assert_called_once_with("ExperimentalMode", False)
    self.events.add.assert_called_once_with(EventNameSP.experimentalModeSwitched)

  def test_hold_toggles_only_once(self):
    self._hold(3 * DISTANCE_LONG_PRESS)

    self.params.put_bool.assert_called_once_with("ExperimentalMode", True)

  def test_short_press_does_not_toggle(self):
    self._hold(DISTANCE_LONG_PRESS // 2)
    self._update(False)

    self.params.put_bool.assert_not_called()
    assert not self.helper.experimental_mode_switched

  def test_no_toggle_without_openpilot_longitudinal(self):
    self.cp.openpilotLongitudinalControl = False

    self._hold(DISTANCE_LONG_PRESS)

    self.params.put_bool.assert_not_called()


if __name__ == "__main__":
  unittest.main()
