import QtQuick

Rectangle {
    id: buttonRoot

    property string text: ""
    property color bgColor: "#09090b"
    property color hoverColor: "#ffffff"
    property color textColor: "#ffffff"
    property color textHoverColor: "#09090b"

    signal clicked()

    width: 200
    height: 50
    radius: 10
    color: mouseArea.containsMouse ? hoverColor : bgColor
    border.color: mouseArea.containsMouse ? "#ffffff" : "#27272a"
    border.width: 1

    scale: mouseArea.containsMouse ? 1.03 : 1.0

    Behavior on color {
        ColorAnimation { duration: 150 }
    }

    Behavior on scale {
        NumberAnimation { duration: 150; easing.type: Easing.OutQuad }
    }

    Text {
        anchors.centerIn: parent
        text: buttonRoot.text
        color: mouseArea.containsMouse ? textHoverColor : textColor
        font.pixelSize: 18
        font.bold: true
        font.family: "Outfit"
    }

    MouseArea {
        id: mouseArea
        anchors.fill: parent
        hoverEnabled: true
        onClicked: buttonRoot.clicked()
    }
}
