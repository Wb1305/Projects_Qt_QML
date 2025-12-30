import QtQuick

Window {
    width: 600
    height: 600
    visible: true
    title: qsTr("Hello World")

    Item{
        width: Backend.aSize.width
        height: Backend.aSize.height

        Column{
            anchors.centerIn: parent
            spacing: 5
            Text{
                text: "This is String: " + Backend.aString
            }
            Text{
                text:"This is size(): "+ Backend.aSize
            }
            Text{
                text: "This is datetime: "+ Backend.aDateTime
            }
        }

    }

}
