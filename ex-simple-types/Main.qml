import QtQuick

Window{
    width: 400
    height: 400
    visible: true
    title: qsTr("Hello World")
    Item  {
        width: aSize.width
        height: aSize.height
        Column{

            anchors.centerIn: parent
            spacing: 10
            Text{
                text: "The string: " + aString
            }
            Text{
                text: "The size: "+ aSize
            }
            Text { text: "Today is: " + today }
        }

    }
}


