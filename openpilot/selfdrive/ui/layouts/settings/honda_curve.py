import raylib_nb as rl

from openpilot.selfdrive.ui.layouts.settings.initial_cruise_speed import RepeatButton
from openpilot.selfdrive.ui.ui_state import ui_state
from openpilot.system.ui.lib.application import FontWeight, TextAlignment
from openpilot.system.ui.lib.multilang import tr
from openpilot.system.ui.widgets.label import gui_label
from openpilot.system.ui.widgets.list_view import ItemAction, BUTTON_HEIGHT, BUTTON_BORDER_RADIUS

HONDA_CURVE_PARAM = "HondaCurveParams"
HONDA_CURVE_MIN = 0
HONDA_CURVE_MAX = 100
STEP_BUTTON_WIDTH = 160
VALUE_FONT_SIZE = 50


def get_honda_curve_offset() -> int:
  value = ui_state.params.get(HONDA_CURVE_PARAM, return_default=True)
  return int(max(HONDA_CURVE_MIN, min(HONDA_CURVE_MAX, round(float(value)))))


def set_honda_curve_offset(offset: int) -> None:
  offset = int(max(HONDA_CURVE_MIN, min(HONDA_CURVE_MAX, offset)))
  ui_state.params.put(HONDA_CURVE_PARAM, float(offset), block=True)
  ui_state.update_params()


def honda_curve_unit() -> str:
  return tr("km/h") if ui_state.is_metric else tr("mph")


class HondaCurveControl(ItemAction):
  def __init__(self):
    super().__init__(width=580)
    self._value = get_honda_curve_offset()

    self._decrease = self._child(RepeatButton("-", lambda: self._adjust(-1), VALUE_FONT_SIZE))
    self._increase = self._child(RepeatButton("+", lambda: self._adjust(1), VALUE_FONT_SIZE))
    self._decrease.set_enabled(lambda: self.enabled and self._value > HONDA_CURVE_MIN)
    self._increase.set_enabled(lambda: self.enabled and self._value < HONDA_CURVE_MAX)
    self._decrease.set_touch_valid_callback(self._touch_valid)
    self._increase.set_touch_valid_callback(self._touch_valid)

  def refresh(self):
    self._value = get_honda_curve_offset()

  def _adjust(self, step: int):
    self._value += step
    set_honda_curve_offset(self._value)

  def _render(self, rect):
    y = rect.y + (rect.height - BUTTON_HEIGHT) / 2
    self._decrease.render(rl.Rectangle(rect.x, y, STEP_BUTTON_WIDTH, BUTTON_HEIGHT))
    self._increase.render(rl.Rectangle(rect.x + rect.width - STEP_BUTTON_WIDTH, y, STEP_BUTTON_WIDTH, BUTTON_HEIGHT))
    text = f"{self._value}"
    gui_label(rl.Rectangle(rect.x + STEP_BUTTON_WIDTH, y, rect.width - 2 * STEP_BUTTON_WIDTH, BUTTON_HEIGHT), text, VALUE_FONT_SIZE,
              color=rl.WHITE if self.enabled else rl.GRAY, font_weight=FontWeight.MEDIUM, alignment=TextAlignment.CENTER)