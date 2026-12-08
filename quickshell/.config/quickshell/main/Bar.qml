import Quickshell
import QtQuick

Scope {
  Variants {
    model: Quickshell.screens

    PanelWindow {
      required property var modelData
      screen: modelData

      anchors { top: true; bottom: true; left: true }
      implicitWidth: Theme.barSize
      color: Theme.backgroundColor

      ClockWidget {
        anchors.centerIn: parent
      }
    }
  }
}