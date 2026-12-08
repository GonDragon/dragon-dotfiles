import Quickshell.Hyprland
import QtQuick
import qs.Theme

Item {
  implicitWidth: Theme.barSize
  implicitHeight: dots.implicitHeight + 16

  Column {
    id: dots
    anchors.centerIn: parent
    spacing: 8

    Repeater {
      model: 4

      Rectangle {
        required property int index

        width: 10
        height: 10
        radius: 5
        color: Hyprland.focusedWorkspace?.id === index + 1 ? Theme.textColor : Theme.inactiveColor
      }
    }
  }
}
