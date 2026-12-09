import QtQuick
import qs.Theme

CyberText {
  width: Theme.barSize
  height: Theme.barSize
  horizontalAlignment: Text.AlignHCenter
  verticalAlignment: Text.AlignVCenter

  font.family: Theme.iconFontFamily
  font.weight: Font.Black // el estilo Solid de Font Awesome es peso 900

  text: "" // power-off
}
