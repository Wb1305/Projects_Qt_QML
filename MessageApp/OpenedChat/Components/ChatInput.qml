import QtQuick 2.15
import QtQuick.Controls

Rectangle {
    width: parent.width * 0.87
    anchors{
        bottom: parent.bottom
        horizontalCenter: parent.horizontalCenter
        bottomMargin: 15
    }
    height: 50
    color: "#f0f0f0f0"
    radius: height/2

    TextArea{
        id: msgField
        anchors{
            left: parent.left
            right: sendBtn.left
            margins: 10
            verticalCenter: parent.verticalCenter
        }
        height: parent.height * 0.8
        clip: true
        verticalAlignment: Qt.AlignVCenter
        wrapMode: TextArea.Wrap
        placeholderText: "Type your message here ..."
        font.pixelSize: 14
        opacity: 1
        // background: Rectangle{
        //     anchors.fill: parent
        //     color:"transparent"
        // }
        background: null
    }

    Rectangle{
        id: sendBtn
        height: parent.height * 0.8
        width: height
        radius: height/2
        anchors.right: parent.right
        // anchors.left: msgField.right
        anchors.rightMargin: 8
        anchors.verticalCenter: parent.verticalCenter
        color: "#32CEF2"
        Image{
            source: "../../Assets/Images/send.png"
            anchors.fill: parent
            fillMode: Image.PreserveAspectFit
            scale: 0.6
        }
        MouseArea{
            anchors.fill: parent
            onClicked:{
                console.log("Click send message...")
            }
        }
    }
}
