import Quickshell
import QtQuick
import qs.Theme
import qs.Sidebar.Widgets.Power
import qs.Sidebar.Widgets.Workspaces
import qs.Sidebar.Widgets.Tray
import qs.Sidebar.Widgets.Network
import qs.Sidebar.Widgets.Volume
import qs.Sidebar.Widgets.Clock
import qs.Sidebar.Widgets.Weather
import qs.Sidebar.Widgets.Battery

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

        Power {}
        Workspaces {}
      }

      Column {
        anchors { verticalCenter: parent.verticalCenter; left: parent.left; right: parent.right }

        Tray {}
      }

      Column {
        anchors { bottom: parent.bottom; left: parent.left; right: parent.right }

        Network {}
        Volume {}
        Clock {
          anchors.horizontalCenter: parent.horizontalCenter
        }
        Weather {}
        Battery {}
      }
    }
  }
}