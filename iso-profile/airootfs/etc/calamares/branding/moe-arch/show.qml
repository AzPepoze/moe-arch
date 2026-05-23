import QtQuick
import QtQuick.Layouts

Rectangle {
    id: presentationRoot
    width: 600
    height: 400
    color: "#09090b"

    Repeater {
        model: 40
        Rectangle {
            x: Math.random() * parent.width
            y: Math.random() * parent.height
            width: Math.random() > 0.5 ? 2 : 1
            height: width
            radius: width / 2
            color: "#ffffff"
            opacity: 0.2 + Math.random() * 0.6

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                running: true
                PauseAnimation { duration: Math.random() * 1500 }
                NumberAnimation { to: 0.1; duration: 1000 }
                NumberAnimation { to: 0.8; duration: 1000 }
            }
        }
    }

    Timer {
        interval: 6000
        running: true
        repeat: true
        onTriggered: {
            slideLoader.sourceComponent = (slideLoader.sourceComponent === slide1) ? slide2 : slide1
        }
    }

    Loader {
        id: slideLoader
        anchors.fill: parent
        sourceComponent: slide1

        Behavior on opacity {
            NumberAnimation { duration: 500 }
        }
    }

    Component {
        id: slide1
        Item {
            ColumnLayout {
                anchors.centerIn: parent
                spacing: 20
                Text {
                    Layout.alignment: Qt.AlignHCenter
                    text: "Moe-Arch"
                    color: "#ffffff"
                    font.pixelSize: 36
                    font.bold: true
                    font.family: "Outfit"
                }
                Text {
                    Layout.alignment: Qt.AlignHCenter
                    text: "Installing your new minimal starry system..."
                    color: "#a1a1aa"
                    font.pixelSize: 18
                    font.family: "Outfit"
                }
            }
        }
    }

    Component {
        id: slide2
        Item {
            ColumnLayout {
                anchors.centerIn: parent
                spacing: 20
                Text {
                    Layout.alignment: Qt.AlignHCenter
                    text: "Pure Arch Linux Base"
                    color: "#ffffff"
                    font.pixelSize: 36
                    font.bold: true
                    font.family: "Outfit"
                }
                Text {
                    Layout.alignment: Qt.AlignHCenter
                    text: "Fast, responsive, and completely customizable."
                    color: "#a1a1aa"
                    font.pixelSize: 18
                    font.family: "Outfit"
                }
            }
        }
    }
}
