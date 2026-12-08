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

      Column {
        anchors { top: parent.top; left: parent.left; right: parent.right }

        PowerWidget {}
        WorkspacesWidget {}
      }

      Column {
        anchors { verticalCenter: parent.verticalCenter; left: parent.left; right: parent.right }

        TrayWidget {}
      }

      Column {
        anchors { bottom: parent.bottom; left: parent.left; right: parent.right }

        NetworkWidget {}
        VolumeWidget {}
        ClockWidget {
          anchors.horizontalCenter: parent.horizontalCenter
        }
        WeatherWidget {}
        BatteryWidget {}
      }
    }
  }
}