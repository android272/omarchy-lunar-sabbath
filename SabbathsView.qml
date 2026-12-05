import QtQuick
import qs.Commons
import qs.Commons as Commons

Column {
  id: root

  property var sabbaths: []
  property string ruleShort: ""
  signal pickDate(string iso)

  spacing: Style.spacing.sm
  width: parent ? parent.width : implicitWidth

  Text {
    width: parent.width
    text: "Upcoming under " + root.ruleShort
    color: Commons.Color.popups.text
    opacity: 0.7
    wrapMode: Text.WordWrap
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
  }

  Repeater {
    model: root.sabbaths
    delegate: Rectangle {
      id: row
      required property var modelData
      width: root.width
      implicitHeight: Math.max(moonSlot.height, body.implicitHeight) + Style.space(14)
      radius: Style.space(6)
      color: modelData.isToday ? Util.alpha("#e0b44c", 0.2) : Util.alpha(Commons.Color.popups.text, 0.04)
      border.width: 1
      border.color: modelData.isToday ? "#e0b44c" : Util.alpha(Commons.Color.popups.text, 0.14)

      Row {
        id: contentRow
        anchors.fill: parent
        anchors.leftMargin: Style.space(10)
        anchors.rightMargin: Style.space(10)
        anchors.topMargin: Style.space(7)
        anchors.bottomMargin: Style.space(7)
        spacing: Style.space(10)

        Item {
          id: moonSlot
          width: Style.space(32)
          height: Style.space(32)
          anchors.verticalCenter: parent.verticalCenter

          MoonDisk {
            anchors.centerIn: parent
            size: Style.space(30)
            phaseAngleDeg: row.modelData.phaseAngleDeg || 0
            accent: row.modelData.moonAccent || ""
            litColor: Commons.Color.popups.text
            shadowColor: Commons.Color.popups.background
            rimColor: Util.alpha(Commons.Color.popups.text, 0.85)
          }
        }

        Column {
          id: body
          width: contentRow.width - moonSlot.width - contentRow.spacing
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(2)
          Text {
            width: parent.width
            text: row.modelData.dateLabel + (row.modelData.isToday ? "  ·  today" : "")
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            font.bold: true
            elide: Text.ElideRight
          }
          Text {
            width: parent.width
            text: "Lunar day " + row.modelData.lunarDay + " · " + row.modelData.weekdayName + " · " + row.modelData.countdown
            color: Commons.Color.popups.text
            opacity: 0.72
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
            elide: Text.ElideRight
          }
        }
      }

      MouseArea {
        anchors.fill: parent
        onClicked: root.pickDate(row.modelData.iso)
      }
      Accessible.role: Accessible.Button
      Accessible.name: row.modelData.dateLabel + " Sabbath"
      Accessible.onPressAction: root.pickDate(row.modelData.iso)
    }
  }

  Text {
    width: parent.width
    text: "Choosing a Sabbath moves Tonight, the calendar, and the cycle to that date."
    color: Commons.Color.popups.text
    opacity: 0.55
    wrapMode: Text.WordWrap
    font.family: Style.font.family
    font.pixelSize: Style.font.caption
  }
}
