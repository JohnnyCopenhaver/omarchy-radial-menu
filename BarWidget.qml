import QtQuick
import qs.Ui

BarWidget {
  id: root
  moduleName: "omarchy.menu"
  fixedEdge: "center"

  // On a left/right bar the slot spans the bar's width (root.barSize) and the
  // icon keeps a square slot; on top/bottom it follows the button.
  implicitWidth: root.vertical ? root.barSize : button.implicitWidth
  implicitHeight: root.vertical ? button.implicitHeight : root.barSize

  BarIconButton {
    id: button
    anchors.fill: parent
    bar: root.bar
    text: ""
    fontFamily: "omarchy"
    onPressed: function(button) {
      if (!root.bar) return
      if (button === Qt.RightButton) root.bar.run("xdg-terminal-exec")
      else root.bar.run("omarchy-shell shell toggle omarchy.menu '{\"menu\":\"root\"}'")
    }
  }
}
