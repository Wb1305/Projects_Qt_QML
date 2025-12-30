import QtQuick
import QtQuick.Controls

Window {
    width: 200
    height: 200
    visible: true
    title: qsTr("Hello World")

    Column{
        id: col
        anchors.centerIn: parent
        TextField{
            id: txtField
            placeholderText:"Enter name..."
        }

        Button{
            text: "Enter"
            onClicked: {
                // myObject.name = txtField.text
                myObject.setName(txtField.text)
            }
        }

        Text{
            text: "Name: " + myObject.name

        }
    }
}
