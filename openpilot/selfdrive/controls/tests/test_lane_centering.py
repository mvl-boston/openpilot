import unittest
from types import SimpleNamespace

import numpy as np

from openpilot.common.parameterized import parameterized
from openpilot.selfdrive.controls.lib.lane_centering import LaneCenteringController

_V_EGO = 20.0
_XS = np.linspace(0.0, 50.0, 52)


def _path(y, y_std=0.1):
  return SimpleNamespace(
    x=_XS.copy(),
    y=np.full_like(_XS, float(y)),
    yStd=np.full_like(_XS, float(y_std)),
  )


def _model(left=-1.8, right=1.8, model_y=0.0, lane_prob=0.9, lane_std=0.1, path_std=0.1, lane_change=0):
  return SimpleNamespace(
    laneLines=[_path(0.0), _path(left), _path(right), _path(0.0)],
    laneLineProbs=[0.0, lane_prob, lane_prob, 0.0],
    laneLineStds=[0.0, lane_std, lane_std, 0.0],
    position=_path(model_y, path_std),
    meta=SimpleNamespace(laneChangeState=lane_change),
  )


def _update(controller, model, *, offset=0.0, authority=1.0, enabled=True, active=True, valid=True, speed=_V_EGO,
            pause_on_signal=False, turn_signal_active=False):
  return controller.update(0.0, model, speed, enabled, offset, authority, active, valid,
                           pause_on_signal, turn_signal_active)


def _converge(model, *, offset=0.0, authority=1.0):
  controller = LaneCenteringController()
  output = 0.0
  for _ in range(300):
    output = _update(controller, model, offset=offset, authority=authority)
  return controller, output


class TestLaneCentering(unittest.TestCase):
  @parameterized.expand([
    ({"enabled": False},),
    ({"active": False},),
    ({"valid": False},),
    ({"speed": 4.9},),
  ])
  def test_hard_gates_are_noop(self, kwargs):
    self.assertEqual(_update(LaneCenteringController(), _model(left=-1.5, right=2.1), **kwargs), 0.0)

  def test_lane_change_is_noop(self):
    self.assertEqual(_update(LaneCenteringController(), _model(left=-1.5, right=2.1, lane_change=1)), 0.0)

  def test_turn_signal_fades_lane_centering_correction(self):
    model = _model(left=-1.5, right=2.1)
    controller, centered = _converge(model, authority=0.0)
    fading = _update(controller, model, authority=0.0, pause_on_signal=True, turn_signal_active=True)
    self.assertLess(0.0, fading)
    self.assertLess(fading, centered)

    for _ in range(300):
      fading = _update(controller, model, authority=0.0, pause_on_signal=True, turn_signal_active=True)
    self.assertLess(abs(fading), 1e-6)

  def test_turn_signal_pause_can_be_disabled(self):
    model = _model(left=-1.5, right=2.1)
    _, output = _converge(model, authority=0.0)
    controller, _ = _converge(model, authority=0.0)
    signaled = _update(controller, model, authority=0.0, turn_signal_active=True)
    self.assertAlmostEqual(signaled, output, places=7)

  @parameterized.expand([
    ("prob", np.nan),
    ("prob", 1.1),
    ("std", np.nan),
    ("std", -0.1),
  ])
  def test_invalid_lane_confidence_is_rejected(self, field, value):
    model = _model(left=-1.5, right=2.1)
    values = model.laneLineProbs if field == "prob" else model.laneLineStds
    values[1] = value
    self.assertEqual(_update(LaneCenteringController(), model), 0.0)

  def test_input_must_cover_lookahead(self):
    model = _model(left=-1.5, right=2.1)
    model.laneLines[1].x = model.laneLines[1].x[:10]
    model.laneLines[1].y = model.laneLines[1].y[:10]
    self.assertEqual(_update(LaneCenteringController(), model), 0.0)

  def test_lane_center_error_steers_toward_center(self):
    _, right = _converge(_model(left=-1.5, right=2.1), authority=0.0)
    _, left = _converge(_model(left=-2.1, right=1.5), authority=0.0)
    self.assertGreater(right, 0.0)
    self.assertLess(left, 0.0)

  def test_small_center_error_does_not_chatter(self):
    _, output = _converge(_model(left=-1.75, right=1.85), authority=0.0)
    self.assertEqual(output, 0.0)

  def test_offset_direction(self):
    _, right = _converge(_model(), offset=0.2, authority=0.0)
    _, left = _converge(_model(), offset=-0.2, authority=0.0)
    self.assertGreater(right, 0.0)
    self.assertLess(left, 0.0)

  def test_offset_is_reduced_in_narrow_lane(self):
    narrow = _model(left=-1.3, right=1.3)
    _, at_safe_limit = _converge(narrow, offset=0.2, authority=0.0)
    _, above_safe_limit = _converge(narrow, offset=0.3, authority=0.0)
    self.assertAlmostEqual(at_safe_limit, above_safe_limit)

  def test_confident_e2e_path_can_fully_break_in(self):
    model = _model(left=-1.0, right=2.6, model_y=0.0, path_std=0.1)
    _, lane_authority = _converge(model, authority=0.0)
    _, e2e_authority = _converge(model, authority=1.0)
    self.assertGreater(lane_authority, 0.0)
    self.assertLess(abs(e2e_authority), 1e-9)

  def test_uncertain_e2e_path_does_not_break_in(self):
    model = _model(left=-1.0, right=2.6, model_y=0.0, path_std=0.6)
    _, output = _converge(model, authority=1.0)
    self.assertGreater(output, 0.0)

  def test_e2e_authority_blends_lane_correction(self):
    model = _model(left=-1.2, right=2.4, model_y=0.0, path_std=0.1)
    _, lane_only = _converge(model, authority=0.0)
    _, blended = _converge(model, authority=0.5)
    _, e2e = _converge(model, authority=1.0)
    self.assertGreater(lane_only, blended)
    self.assertGreater(blended, e2e)
    self.assertGreaterEqual(e2e, 0.0)

  def test_confident_e2e_authority_starts_before_large_offset(self):
    model = _model(left=-1.7, right=2.1, model_y=0.0, path_std=0.1)
    _, lane_only = _converge(model, authority=0.0)
    _, e2e = _converge(model, authority=1.0)
    self.assertGreater(lane_only, e2e)
    self.assertGreater(e2e, 0.0)

  def test_confidence_loss_drops_filtered_correction(self):
    controller, output = _converge(_model(left=-1.5, right=2.1), authority=0.0)
    self.assertGreater(output, 0.0)
    fading = _update(controller, _model(left=-1.5, right=2.1, lane_prob=0.2), authority=0.0)
    self.assertLess(0.0, fading)
    self.assertLess(fading, output)

    for _ in range(300):
      fading = _update(controller, _model(left=-1.5, right=2.1, lane_prob=0.2), authority=0.0)
    self.assertLess(abs(fading), 1e-6)

  def test_correction_is_smoothed_and_capped(self):
    controller = LaneCenteringController()
    model = _model(left=0.0, right=3.0, path_std=0.6)
    first = _update(controller, model, authority=0.0)
    _, steady = _converge(model, authority=0.0)
    self.assertLess(0.0, first)
    self.assertLess(first, steady)
    self.assertAlmostEqual(steady, 0.004 * 0.30, delta=1e-6)
