import QtQuick
import QtQuick.Controls

Window {
    width: 200
    height: 200
    visible: true
    title: qsTr("Hello World")

    Column {
        anchors.centerIn: parent

        TextField {
            id: input
            placeholderText: "Enter a name..."
        }

        Button {
            text: "Set Name"
            onClicked: {
                myObject.name = input.text; // Set the property
                myObject.showMessage();    // Call the method
            }
        }

        Text {
            text: "Name: " + myObject.name // Display the property
        }
    }
}
