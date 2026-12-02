import QtQuick
import qs.Commons

Column {
  id: root

  property var events: []
  spacing: Style.spacing.md
  width: parent ? parent.width : implicitWidth

  Text {
    width: parent.width
    visible: !root.events || root.events.length === 0
    text: "No events found in the next year of this offline calculation."
    color: Color.popups.text
    wrapMode: Text.WordWrap
    font.family: Style.font.family
    font.pixelSize: Style.font.bodySmall
  }

  Repeater {
    model: root.events
    delegate: Rectangle {
      id: card
      required property var modelData
      readonly property var moon: modelData.moon || ({ phaseAngleDeg: 0, accent: "", apparentScale: 1 })
      readonly property string accent: moon.accent || ""
      readonly property color accentColor: accent === "red" ? "#d05a5a" : (accent === "blue" ? "#6ea8ff" : "transparent")
      readonly property bool hasAccent: accent === "red" || accent === "blue"

      width: root.width
      implicitHeight: Math.max(moonSlot.height, body.implicitHeight) + Style.space(18)
      radius: Style.space(6)
      color: hasAccent ? Util.alpha(accentColor, 0.08) : Util.alpha(Color.popups.text, 0.05)
      border.width: 1
      border.color: hasAccent ? Util.alpha(accentColor, 0.45) : Util.alpha(Color.popups.text, 0.16)

      Row {
        id: row
        anchors.fill: parent
        anchors.margins: Style.space(10)
        spacing: Style.space(10)

        Item {
          id: moonSlot
          width: Style.space(56)
          height: Style.space(56)
          anchors.verticalCenter: parent.verticalCenter

          MoonDisk {
            anchors.centerIn: parent
            size: Style.space(48) * (card.moon.apparentScale || 1)
            phaseAngleDeg: card.moon.phaseAngleDeg || 0
            accent: card.accent
            litColor: Color.popups.text
            shadowColor: Color.popups.background
            rimColor: Util.alpha(Color.popups.text, 0.85)
          }
        }

        Column {
          id: body
          width: row.width - moonSlot.width - row.spacing
          spacing: Style.space(3)

          Text {
            width: parent.width
            text: card.modelData.title || card.modelData.type || ""
            color: card.hasAccent ? card.accentColor : Color.popups.text
            font.family: Style.font.family
            font.pixelSize: Style.font.body
            font.bold: true
            wrapMode: Text.WordWrap
          }

          Text {
            width: parent.width
            visible: !!(card.modelData.subtitle && card.modelData.subtitle !== card.modelData.title)
            text: card.modelData.subtitle || ""
            color: Color.popups.text
            opacity: 0.72
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }

          Text {
            width: parent.width
            text: card.modelData.whenLabel || ""
            color: Color.popups.text
            opacity: 0.85
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
          }

          Text {
            width: parent.width
            text: {
              var parts = []
              if (card.modelData.countdown) parts.push(card.modelData.countdown)
              if (card.modelData.magnitudeLabel) parts.push(card.modelData.magnitudeLabel)
              if (card.modelData.durationLabel) parts.push(card.modelData.durationLabel)
              return parts.join(" · ")
            }
            visible: text !== ""
            color: Color.popups.text
            opacity: 0.75
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }

          Text {
            width: parent.width
            visible: !!card.modelData.obscurationLabel
            text: card.modelData.obscurationLabel || ""
            color: Color.popups.text
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
          }

          Text {
            width: parent.width
            visible: !!card.modelData.visibility
            text: card.modelData.visibility || ""
            color: Color.popups.text
            opacity: 0.85
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.bodySmall
          }

          Text {
            width: parent.width
            visible: !!card.modelData.note
            text: card.modelData.note || ""
            color: Color.popups.text
            opacity: 0.55
            wrapMode: Text.WordWrap
            font.family: Style.font.family
            font.pixelSize: Style.font.caption
          }
        }
      }
    }
  }

  Text {
    width: parent.width
    text: "Times are offline approximations. Blue/black moons use the calendar-month definition. Blood moons are total lunar eclipses."
    color: Color.popups.text
    opacity: 0.55
    wrapMode: Text.WordWrap
    font.family: Style.font.family
    font.pixelSize: Style.font.caption
  }
}
