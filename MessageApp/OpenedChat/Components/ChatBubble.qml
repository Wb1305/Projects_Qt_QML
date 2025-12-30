import QtQuick 2.15

Item {
    width: parent.width
    height: bubble.height + 24

    //show msg
    Rectangle{
        id: bubble
        width: Math.min(msgText.implicitWidth + 24, openedMessageList.width*0.8)
        height: msgText.implicitHeight + 24
        radius: 12
        color: model.sender ? "#32CEF2":"white"
        //message
        Text{
            id: msgText
            text: model.msg
            anchors.fill: parent
            anchors.margins: 12
            wrapMode: TextInput.Wrap
            opacity: 0.8
            font.pointSize: 13
            verticalAlignment: Qt.AlignVCenter
            // horizontalAlignment: Qt.AlignRight
            // horizontalAlignment: model.sender ? Qt.AlignLeft : Qt.AlignRight
        }
        anchors.right : model.sender ? parent.right : undefined
    }

    //show time
    Text{
        text: model.time
        anchors.top: bubble.bottom; anchors.topMargin: 5
        anchors.left: bubble.left
        anchors.right: model.sender ? undefined : bubble.right
        horizontalAlignment: sender ? Qt.AlignLeft : Qt.AlignRight
        width: bubble.width
        height: 20
        color: "white"
        font.pixelSize: 10
        visible: true
        opacity: 0.4
    }

}
