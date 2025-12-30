import QtQuick

Window {
    width: 640
    height: 480
    visible: true
    title: qsTr("Example 2")

    Rectangle{
        id: rec1
        implicitWidth: img.implicitWidth
        implicitHeight: img.implicitHeight
        color: "lightblue"

        Image {
            id: img
            source: "./assets/img/1.jpg"
            anchors.fill: parent
            anchors.margins: 5
        }
    }

    Rectangle{
        id: rec2
        width: 400
        height:400
        anchors{
            top: rec1.bottom
            topMargin: 5
        }

        rotation: 45
        scale: 0.5

        gradient: Gradient{
            GradientStop{
                id: gradtop
                position: 0
                color: mounseare.pressed ? "black" : "blue"
            }

            GradientStop{
                id: gradmid
                position: 0.5
                color: mounseare.containsMouse ? "purple" : "white"
            }

            GradientStop{
                id: gradbot
                position: 1
                color: mounseare.pressed ? "gray" :"green"
            }
        }

        MouseArea{
            id: mounseare
            anchors.fill: parent
            hoverEnabled: true
            onClicked: {
                gradtop.color = "red"
                gradbot.color = "yellow"
            }
        }
    }

}
