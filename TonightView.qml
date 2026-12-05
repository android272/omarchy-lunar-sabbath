import QtQuick
import qs.Commons
import qs.Commons as Commons

Column {
  id: root

  property var day: null
  property var phases: []
  property bool viewingToday: true
  property string basisFooter: ""

  readonly property bool skyReady: root.day && root.day.hasLocation === true
  readonly property string riseValue: {
    if (!root.skyReady) return "—"
    return root.day.moonrise !== "" ? root.day.moonrise : "None"
  }
  readonly property string setValue: {
    if (!root.skyReady) return "—"
    return root.day.moonset !== "" ? root.day.moonset : "None"
  }
  readonly property string horizonValue: root.skyReady && root.day.horizonLabel ? root.day.horizonLabel : "—"
  readonly property var skyMetrics: [
    { icon: "rise", label: "Moonrise", value: root.riseValue },
    { icon: "set", label: "Moonset", value: root.setValue },
    { icon: "horizon", label: "Horizon", value: root.horizonValue }
  ]

  spacing: Style.spacing.md
  width: parent ? parent.width : implicitWidth

  MoonDisk {
    anchors.horizontalCenter: parent.horizontalCenter
    size: Style.space(132)
    phaseAngleDeg: root.day ? root.day.phaseAngleDeg : 0
    accent: root.day ? (root.day.moonAccent || "") : ""
    sabbath: root.day ? root.day.isSabbath : false
    litColor: Commons.Color.popups.text
    shadowColor: Commons.Color.popups.background
    rimColor: Util.alpha(Commons.Color.popups.text, 0.85)
  }

  Text {
    width: parent.width
    text: root.day ? root.day.phaseName : "Moon"
    color: Commons.Color.popups.text
    font.family: Style.font.family
    font.pixelSize: Style.font.heading
    font.bold: true
    horizontalAlignment: Text.AlignHCenter
  }

  Text {
    width: parent.width
    text: root.day
      ? (root.day.illuminationPercent + "% illuminated · lunar day "
        + root.day.lunarDay + " of " + root.day.monthLength
        + " · age " + root.day.ageDays + " days")
      : ""
    color: Commons.Color.popups.text
    opacity: 0.78
    wrapMode: Text.WordWrap
    horizontalAlignment: Text.AlignHCenter
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
  }

  Text {
    width: parent.width
    visible: !root.viewingToday
    text: "Viewing " + (root.day ? root.day.dateLabel : "another date") + ", not today."
    color: Commons.Color.popups.text
    opacity: 0.62
    horizontalAlignment: Text.AlignHCenter
    font.family: Style.font.family
    font.pixelSize: Style.font.caption
  }

  Rectangle {
    id: skyBox
    width: parent.width
    implicitHeight: Style.space(88)
    radius: Style.space(6)
    color: Util.alpha(Commons.Color.popups.text, 0.05)
    border.width: 1
    border.color: Util.alpha(Commons.Color.popups.text, 0.16)

    Row {
      anchors.fill: parent

      Repeater {
        model: root.skyMetrics

        delegate: Item {
          id: skyCell
          required property var modelData
          required property int index
          width: skyBox.width / 3
          height: skyBox.height

          Rectangle {
            visible: skyCell.index > 0
            anchors.left: parent.left
            anchors.verticalCenter: parent.verticalCenter
            width: 1
            height: parent.height - Style.space(20)
            color: Util.alpha(Commons.Color.popups.text, 0.16)
          }

          Column {
            anchors.centerIn: parent
            width: parent.width - Style.space(8)
            spacing: Style.space(3)

            Item {
              width: parent.width
              height: skyMark.implicitHeight
              SkyIcon {
                id: skyMark
                anchors.horizontalCenter: parent.horizontalCenter
                name: skyCell.modelData.icon
                size: Style.space(18)
                color: Commons.Color.popups.text
              }
            }
            Text {
              width: parent.width
              text: skyCell.modelData.label
              color: Commons.Color.popups.text
              opacity: 0.6
              horizontalAlignment: Text.AlignHCenter
              font.family: Style.font.family
              font.pixelSize: Style.font.caption
            }
            Text {
              width: parent.width
              text: skyCell.modelData.value
              color: Commons.Color.popups.text
              horizontalAlignment: Text.AlignHCenter
              elide: Text.ElideRight
              font.family: Style.font.family
              font.pixelSize: Style.font.body
              font.bold: true
            }
          }
        }
      }
    }
  }

  Text {
    width: parent.width
    text: root.day ? root.day.riseSetNote : ""
    visible: root.day && root.day.riseSetNote !== ""
    color: Commons.Color.popups.text
    opacity: 0.75
    wrapMode: Text.WordWrap
    horizontalAlignment: Text.AlignHCenter
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
  }

  Text {
    width: parent.width
    text: "Upcoming phases"
    color: Commons.Color.popups.text
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
    font.bold: true
  }

  Repeater {
    model: root.phases
    delegate: Rectangle {
      id: phaseCard
      required property var modelData
      width: root.width
      implicitHeight: Math.max(moonSlot.height, phaseBody.implicitHeight) + Style.space(14)
      radius: Style.space(6)
      color: Util.alpha(Commons.Color.popups.text, 0.04)
      border.width: 1
      border.color: Util.alpha(Commons.Color.popups.text, 0.14)

      Row {
        id: phaseRow
        anchors.left: parent.left
        anchors.right: parent.right
        anchors.leftMargin: Style.space(10)
        anchors.rightMargin: Style.space(10)
        anchors.verticalCenter: parent.verticalCenter
        spacing: Style.space(10)

        Item {
          id: moonSlot
          width: Style.space(32)
          height: Style.space(32)
          anchors.verticalCenter: parent.verticalCenter

          MoonDisk {
            anchors.centerIn: parent
            size: Style.space(30)
            phaseAngleDeg: phaseCard.modelData.angle
            accent: phaseCard.modelData.moonAccent || ""
            litColor: Commons.Color.popups.text
            shadowColor: Commons.Color.popups.background
            rimColor: Util.alpha(Commons.Color.popups.text, 0.85)
          }
        }

        Column {
          id: phaseBody
          width: phaseRow.width - moonSlot.width - phaseRow.spacing
          anchors.verticalCenter: parent.verticalCenter
          spacing: Style.space(2)

          Text {
            width: parent.width
            text: phaseCard.modelData.name
            color: Commons.Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
            font.bold: true
            elide: Text.ElideRight
          }

          Text {
            width: parent.width
            text: phaseCard.modelData.whenLabel + " · " + phaseCard.modelData.countdown
            color: Commons.Color.popups.text
            opacity: 0.68
            elide: Text.ElideRight
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }
        }
      }
    }
  }

  Text {
    width: parent.width
    text: root.basisFooter
    color: Commons.Color.popups.text
    opacity: 0.55
    wrapMode: Text.WordWrap
    horizontalAlignment: Text.AlignHCenter
    font.family: Style.font.family
    font.pixelSize: Style.font.caption
  }
}
