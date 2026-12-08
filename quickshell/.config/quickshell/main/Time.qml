pragma Singleton

import Quickshell
import QtQuick

Singleton {
  id: root
  readonly property string time: Qt.formatDateTime(clock.date, "d/MM/yyyy HH.mm:ss")

  readonly property string timeVertical: Qt.formatDateTime(clock.date, "HH\nmm")

  SystemClock {
    id: clock
    precision: SystemClock.Seconds
  }
}