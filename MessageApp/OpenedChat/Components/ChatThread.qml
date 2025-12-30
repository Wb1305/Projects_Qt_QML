import QtQuick 2.15

Rectangle {
    anchors{
        top: parent.top
        left: parent.left
        right: parent.right
        bottom: chatInput.top
    }
    color: "transparent"

    ListView{

        id: openedMessageList
        anchors.fill: parent
        anchors.margins: 16
        model: ListModel{
            ListElement{ msg: "hello..."; time: "12:05"; sender: false }
            ListElement{ msg: "How are you?"; time: "12:05"; sender: false }
            ListElement{ msg: "I'm fine, thank you."; time: "12:10"; sender: true}
        }
        spacing: 8
        clip: true
        delegate: ChatBubble{}
    }

}
