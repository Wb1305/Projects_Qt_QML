import QtQuick

Rectangle{
    property alias text: textInput.text
    radius: 4
    smooth: true
    clip: true
    TextInput{
        id: textInput
        anchors.fill: parent
        anchors.margins: 2

        text: "Enter text..."
        font.pixelSize: parent.height/2
        color: focus ? "black": "gray"
        // onTextChanged: textInput.text = text
    }
}
