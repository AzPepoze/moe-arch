import QtQuick

Item {
    id: starFieldRoot
    anchors.fill: parent

    property int starCount: 100

    Repeater {
        model: starFieldRoot.starCount

        Rectangle {
            id: star

            property int duration: 1500 + Math.random() * 3000
            property int delay: Math.random() * 2000

            x: Math.random() * parent.width
            y: Math.random() * parent.height
            width: Math.random() > 0.8 ? 3 : (Math.random() > 0.5 ? 2 : 1)
            height: width
            radius: width / 2
            color: "#ffffff"
            opacity: 0.1

            SequentialAnimation on opacity {
                loops: Animation.Infinite
                running: true

                PauseAnimation { duration: star.delay }

                NumberAnimation {
                    to: 0.8 + Math.random() * 0.2
                    duration: star.duration / 2
                    easing.type: Easing.InOutQuad
                }

                NumberAnimation {
                    to: 0.1
                    duration: star.duration / 2
                    easing.type: Easing.InOutQuad
                }
            }
        }
    }
}
