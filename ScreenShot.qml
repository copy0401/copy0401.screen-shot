import QtQuick
import qs.Commons as Commons
import qs.Ui

BarIndicator {
  id: root

  Commons.Translations { id: strings; directory: Qt.resolvedUrl("i18n") }

  active: true
  revealWhenInactive: true
  // Align with other BarIndicators: same vertical padding / slot as stock icons.
  verticalPadding: 5
  // Nudge the icon down 1px.
  transform: Translate { y: 1 }
  activeText: ""
  inactiveText: ""
  activeTooltipText: strings.t("screenshot")
  inactiveTooltipText: strings.t("screenshot")

  onPressed: function() {
    if (root.bar) root.bar.run("omarchy-capture-screenshot")
  }
}
