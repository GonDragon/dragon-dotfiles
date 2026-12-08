import Quickshell.Services.UPower
import QtQuick
import qs.Theme

CyberText {
  width: Theme.barSize
  height: Theme.barSize
  horizontalAlignment: Text.AlignHCenter
  verticalAlignment: Text.AlignVCenter
  fontSizeMode: Text.HorizontalFit // "100%" no entra en la barra a tamaño normal

  text: Math.round(UPower.displayDevice.percentage * 100) + "%"
}
