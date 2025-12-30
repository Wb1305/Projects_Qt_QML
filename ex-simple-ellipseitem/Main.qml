import QtQuick
import Shapes 1.0

Window {
    width: 500
    height: 500
    visible: true
    title: qsTr("Hello World")

    Item{
        width: 300
        height: 300
        Ellipse{
            id: ellipse
            anchors.fill: parent
            anchors.margins: 50
            color: "blue"
        }
        Timer{
            interval: 2000
            running: true
            onTriggered: ellipse.color = "red"
        }
    }
}
