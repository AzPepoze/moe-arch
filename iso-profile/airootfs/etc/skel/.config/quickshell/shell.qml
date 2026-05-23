import Quickshell
import QtQuick
import "components"

PanelWindow {
    id: rootWindow

    anchors {
        top: true
        bottom: true
        left: true
        right: true
    }

    color: "#11111b"

    WelcomeScreen {
        anchors.fill: parent

        onTryClicked: {
            Qt.quit()
        }

        onInstallClicked: {
            Quickshell.execDetached(["pkexec", "calamares"])
            Qt.quit()
        }
    }
}
