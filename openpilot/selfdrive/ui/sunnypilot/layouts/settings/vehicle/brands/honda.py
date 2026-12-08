"""
Copyright (c) 2021-, Haibin Wen, sunnypilot, and a number of other contributors.

This file is part of sunnypilot and is licensed under the MIT License.
See the LICENSE.md file in the root directory for more details.
"""
from opendbc.car.honda.values import CAR, HONDA_BOSCH, HondaFlags

from openpilot.selfdrive.ui.sunnypilot.layouts.settings.vehicle.brands.base import BrandSettings
from openpilot.selfdrive.ui.ui_state import ui_state
from openpilot.system.ui.lib.application import gui_app
from openpilot.system.ui.lib.multilang import tr, tr_noop
from openpilot.system.ui.widgets import DialogResult
from openpilot.system.ui.widgets.confirm_dialog import ConfirmDialog
from openpilot.system.ui.sunnypilot.widgets.list_view import toggle_item_sp

DESCRIPTIONS = {
  'enforce_stock_longitudinal': tr_noop(
    'sunnypilot will not take over control of gas and brakes. Factory Honda Nidec longitudinal control will be used.'
  ),
}


class HondaSettings(BrandSettings):
  def __init__(self):
    super().__init__()

    self.enforce_stock_longitudinal = toggle_item_sp(
      lambda: tr("Nidec: Enforce Factory Longitudinal Control"),
      description=lambda: tr(DESCRIPTIONS["enforce_stock_longitudinal"]),
      initial_state=ui_state.params.get_bool("HondaEnforceStockLongitudinal"),
      callback=self._on_enable_enforce_stock_longitudinal,
      enabled=lambda: not ui_state.engaged,
    )

    self.items = [self.enforce_stock_longitudinal, ]

  def _request_onroad_cycle(self):
    # Bosch (alphaLongitudinalAvailable): the CarController applies the change through an onroad cycle
    # itself, after handing longitudinal control back to the stock radar; cycling from here first would
    # stop card before the radar is transmitting again and latch a brake-module fault for the drive.
    # Nidec has no radar to hand back and no controller-side handling, so the cycle is requested here.
    if ui_state.CP is not None and ui_state.CP.alphaLongitudinalAvailable:
      return
    ui_state.params.put_bool("OnroadCycleRequested", True)

  def _on_enable_enforce_stock_longitudinal(self, state: bool):
    if state:
      def confirm_callback(result: int):
        if result == DialogResult.CONFIRM:
          ui_state.params.put_bool("HondaEnforceStockLongitudinal", True)
          self._request_onroad_cycle()
        else:
          self.enforce_stock_longitudinal.action_item.set_state(False)

      content = (f"<h1>{self.enforce_stock_longitudinal.title}</h1><br>" +
                 f"<p>{self.enforce_stock_longitudinal.description}</p>")

      dlg = ConfirmDialog(content, tr("Enable"), rich=True, callback=confirm_callback)
      gui_app.push_widget(dlg)

    else:
      ui_state.params.put_bool("HondaEnforceStockLongitudinal", False)
      self._request_onroad_cycle()

  def update_settings(self):
    nidec = False
    if ui_state.CP is not None and ui_state.CP.brand == "honda":
      nidec = not bool(ui_state.CP.flags & HondaFlags.BOSCH)
    else:
      bundle = ui_state.params.get("CarPlatformBundle")
      if bundle and bundle.get("brand") == "honda":
        platform = bundle.get("platform")
        if platform in CAR:
          nidec = CAR[platform] not in HONDA_BOSCH

    self.enforce_stock_longitudinal.set_visible(nidec)
