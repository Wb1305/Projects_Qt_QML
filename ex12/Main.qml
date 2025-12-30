import QtQuick

Window {
    width: 600
    height: 400
    visible: true
    title: qsTr("Example")

    Rectangle{
        id: recTop
        width: parent.width
        height: parent.height / 2
        color: "blue"
    }

    Rectangle{
        id: recBot
        width: parent.width
        height: parent.height / 2
        anchors.top: recTop.bottom
        color: "gray"
    }

    Rectangle{
        id: bgrCol
        width: parent.width/2
        height: parent.height/4
        anchors.centerIn: parent
        // color: "lightBlue"
        border.color: "red"
        Rectangle{
            id: rec1
            width: bgrCol.width
            height: bgrCol.height
            color: "lightblue"
            anchors.top: bgrCol.top
            TextInput{
                id: textInput
                clip: true
                anchors.centerIn: rec1
                width: rec1.width/2
                height: rec1.height/2
                text:" "
                // onTextChanged:
            }

            Text{
                id: placeholder
                text:"Enter your text here..."
                anchors.fill: textInput
                color: "red"
                visible: textInput.text.length === 0
            }
        }
        Rectangle{
            id: rec2
            width: bgrCol.width
            height: bgrCol.height
            anchors.top: rec1.bottom
            color: "yellow"

            Text{
                anchors.centerIn: rec2
                anchors.topMargin: 5
                text: textInput.text
            }
        }
    }

}
