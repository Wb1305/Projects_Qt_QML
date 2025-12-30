import QtQuick

Window {
    width: window.width
    height: window.height
    visible: true
    title: qsTr("Flipable")

    Rectangle{
        id: window
        width: 200
        height: 200
        color: "lightgray"

        Flipable {

            id: flipable
            anchors.centerIn: parent
            property bool isFlipable: false

            front: Rectangle{

                width: window.width/2
                height: window.height/2
                color: "blue"
                anchors.centerIn: parent
            }

            back: Rectangle{

                width: window.width/2
                height: window.height/2
                color: "red"
                anchors.centerIn: parent
            }

            transform: Rotation{
                axis.x: 1; axis.y: 0; axis.z: 0;
                angle: flipable.isFlipable ? 180 : 0

                Behavior on angle {
                    NumberAnimation {
                        duration: 500
                    }
                }
            }
        }
        MouseArea{
            anchors.fill: parent
            onClicked: flipable.isFlipable = !flipable.isFlipable
        }
    }

}
