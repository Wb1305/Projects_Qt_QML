import QtQuick

FocusScope {
    id: root
    implicitWidth: row.implicitWidth
    implicitHeight: row.implicitHeight
    property alias title: title.text

    Row{
        id: row
        spacing: 20
        anchors.verticalCenter: parent.verticalCenter
        anchors.horizontalCenter: parent.horizontalCenter

        Text{
            id: title
            text: "Enter Title..."
            anchors.verticalCenter: parent.verticalCenter
        }

        Rectangle{
            id: rec
            anchors.verticalCenter: parent.verticalCenter
            width: Math.max(100, root.width - title.width - clearButton.width - row.spacing*2)
            height: Math.max(25, textClearButton.height*2)


            radius: 5
            border {
                color: textInput.activeFocus ? "Black" :  "lightblue"
                width: 3
            }

            TextInput{
                id: textInput
                anchors.centerIn: parent
                width: parent.width - 20
                clip: true
                focus: true

                KeyNavigation.right: clearButton
            }

        }

        Rectangle{
            id: clearButton
            width: textClearButton.width + 20
            height: textClearButton.height + 10
            anchors.verticalCenter: parent.verticalCenter
            Text{
                id: textClearButton
                text: "Clear"
                anchors.centerIn: parent
            }
            color:"lightblue"
            opacity: activeFocus ? 1: 0.2

            KeyNavigation.left: textInput
            Keys.onReturnPressed: textInput.text = ""
        }
    }
}
