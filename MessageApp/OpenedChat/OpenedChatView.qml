import QtQuick 2.15
import "./Components"

Rectangle{
    id: openedChatViewRoot
    color: "#5E6777"
    // radius: mainWindow.radius
    ChatHeader{ id: chatHeader }

    Rectangle{
        id: chatBody
        anchors.bottom: parent.bottom
        width: parent.width
        height: parent.height * 0.9
        color: "#09101A"

        ChatThread{ id: chatThread }

        ChatInput{ id: chatInput }
    }
}
