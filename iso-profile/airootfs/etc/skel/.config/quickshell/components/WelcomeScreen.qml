import QtQuick
import QtQuick.Layouts

Rectangle {
    id: welcomeRoot

    signal tryClicked()
    signal installClicked()

    gradient: Gradient {
        GradientStop { position: 0.0; color: "#000000" }
        GradientStop { position: 1.0; color: "#09090b" }
    }

    StarField {}

    ColumnLayout {
        anchors.centerIn: parent
        spacing: 40

        ColumnLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 10

            Text {
                Layout.alignment: Qt.AlignHCenter
                text: "Moe-Arch"
                color: "#ffffff"
                font.pixelSize: 84
                font.bold: true
                font.family: "Outfit"
            }
        }

        RowLayout {
            Layout.alignment: Qt.AlignHCenter
            spacing: 30

            MoeButton {
                text: "Try Moe-Arch"
                bgColor: "#09090b"
                hoverColor: "#ffffff"
                textColor: "#ffffff"
                textHoverColor: "#09090b"
                onClicked: welcomeRoot.tryClicked()
            }

            MoeButton {
                text: "Install Moe-Arch"
                bgColor: "#ffffff"
                hoverColor: "#e4e4e7"
                textColor: "#09090b"
                textHoverColor: "#09090b"
                onClicked: welcomeRoot.installClicked()
            }
        }
    }
}
