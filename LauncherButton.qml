import QtQuick
import Quickshell
import qs.Commons
import qs.Ui

// Square launcher mark. The host sizes a left/right bar across as barSize and
// reads implicitHeight as the length along the bar, so the slot swaps axes
// with root.vertical. The glyph stays against root.fixedEdge when the slot
// is given more room than the icon.
BarWidget {
  id: root

  moduleName: "gruut.sudoku"

  readonly property int iconSlot: Style.bar.iconSlot
  implicitWidth: root.vertical ? root.barSize : iconSlot
  implicitHeight: root.vertical ? iconSlot : root.barSize

  function toggleGame() {
    Quickshell.execDetached(["omarchy-shell", "shell", "toggle", "gruut.sudoku", "{}"])
  }

  BarIconButton {
    id: button
    bar: root.bar
    text: "9"
    tooltipText: "Sudoku Challenge"
    onPressed: root.toggleGame()

    width: root.vertical ? root.barSize : root.iconSlot
    height: root.vertical ? root.iconSlot : root.barSize
    x: root.vertical
       ? Math.round((parent.width - width) / 2)
       : root.fixedEdge === "end" ? parent.width - width
         : root.fixedEdge === "center" ? Math.round((parent.width - width) / 2)
         : 0
    y: root.vertical
       ? root.fixedEdge === "end" ? parent.height - height
         : root.fixedEdge === "center" ? Math.round((parent.height - height) / 2)
         : 0
       : Math.round((parent.height - height) / 2)
  }
}
