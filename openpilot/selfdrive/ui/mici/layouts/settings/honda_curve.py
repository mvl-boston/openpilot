from collections.abc import Callable

import raylib_nb as rl

from openpilot.selfdrive.ui.layouts.settings.honda_curve import (
  HONDA_CURVE_MAX,
  HONDA_CURVE_MIN,
  get_honda_curve_offset,
  honda_curve_unit,
  set_honda_curve_offset,
)
from openpilot.selfdrive.ui.layouts.settings.initial_cruise_speed import RepeatButton
from openpilot.selfdrive.ui.mici.widgets.button import BigButton, LABEL_COLOR
from openpilot.selfdrive.ui.mici.widgets.dialog import BigDialogBase
from openpilot.system.ui.lib.application import FontWeight, TextAlignment, gui_app
from openpilot.system.ui.lib.multilang import tr
from openpilot.system.ui.lib.text_measure import measure_text_cached
from openpilot.system.ui.widgets import Widget
from openpilot.system.ui.widgets.label import UnifiedLabel
from openpilot.system.ui.widgets.list_view import BUTTON_HEIGHT

STEP_BUTTON_WIDTH = 160
VALUE_FONT_SIZE = 72


class HondaCurveAdjuster(Widget):
  def __init__(self, change_callback: Callable[[], None]):
    super().__init__()
    self._change_callback = change_callback
    self._value = get_honda_curve_offset()
    self._decrease = self._child(RepeatButton("-", lambda: self._adjust(-1), VALUE_FONT_SIZE))
    self._increase = self._child(RepeatButton("+", lambda: self._adjust(1), VALUE_FONT_SIZE))
    self._decrease.set_enabled(lambda: self.enabled and self._value > HONDA_CURVE_MIN)
    self._increase.set_enabled(lambda: self.enabled and self._value < HONDA_CURVE_MAX)

  def show_event(self):
    super().show_event()
    self._value = get_honda_curve_offset()

  def _adjust(self, step: int):
    self._value += step
    set_honda_curve_offset(self._value)
    self._change_callback()

  def _render(self, rect):
    y = rect.y + (rect.height - BUTTON_HEIGHT) / 2
    self._decrease.render(rl.Rectangle(rect.x + 80, y, STEP_BUTTON_WIDTH, BUTTON_HEIGHT))
    self._increase.render(rl.Rectangle(rect.x + rect.width - STEP_BUTTON_WIDTH - 80, y, STEP_BUTTON_WIDTH, BUTTON_HEIGHT))
    font = gui_app.font(FontWeight.BOLD)
    text = str(self._value)
    text_size = measure_text_cached(font, text, VALUE_FONT_SIZE, -3)
    rl.draw_text_ex(font, text, rl.Vector2(rect.x + (rect.width - text_size.x) / 2, y + (BUTTON_HEIGHT - text_size.y) / 2),
                    VALUE_FONT_SIZE, -3, rl.WHITE)


class HondaCurvePicker(BigDialogBase):
  def __init__(self, change_callback: Callable[[], None]):
    super().__init__()
    self._unit_label = self._child(UnifiedLabel("", 36, FontWeight.BOLD, LABEL_COLOR, alignment=TextAlignment.CENTER, letter_spacing=-0.03))
    self._adjuster = self._child(HondaCurveAdjuster(change_callback))

  def show_event(self):
    super().show_event()
    self._unit_label.set_text(tr("below set speed") + f" ({honda_curve_unit()})")

  def _render(self, _):
    self._adjuster.render(self._rect)
    self._unit_label.render(rl.Rectangle(self._rect.x, self._rect.y + 150, self._rect.width, 80))


class HondaCurveButton(BigButton):
  def __init__(self):
    super().__init__(
      "honda curve",
      "0",
      description="How far below the cruise set speed curve slowdown may target (0 disables curve slowdown).",
    )
    self._picker = HondaCurvePicker(self.refresh)
    self.set_click_callback(lambda: gui_app.push_widget(self._picker))
    self.refresh()

  def refresh(self):
    value = get_honda_curve_offset()
    unit = honda_curve_unit()
    if value == 0:
      self.set_value("0")
    else:
      self.set_value(f"{value} {unit}")
