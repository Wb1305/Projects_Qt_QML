import QtQuick 2.15
import QtQuick.Layouts

Rectangle{
    id: contacDelegate
    color: "transparent"

    RowLayout{
        width: parent.width * 0.9
        height: parent.height
        spacing: 10
        // avata img
        Rectangle{
            Layout.preferredWidth: parent.height
            Layout.preferredHeight: parent.height
            radius: width/2
            color: "gray"
            clip: true
            // Image {
            //     id: profileImg
            //     source: "../../Assets/Images/avatar.jpg"
            //     anchors.fill: parent
            //     fillMode: Image.PreserveAspectCrop
            // }

        }
        // content
        ColumnLayout{
            Layout.fillWidth: true
            Layout.preferredHeight: parent.height
            Layout.leftMargin: 8
            spacing: 2
            Layout.topMargin: 5

            Text{
                text: "UserName"
                font.pointSize: 14
                font.bold: true
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "white"
                opacity: 0.9
                verticalAlignment: Qt.AlignBottom
            }
            Text{
                text:"New message..."
                font.pointSize: 10
                // font.bold: true
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "white"
                opacity: 0.6
                verticalAlignment: Qt.AlignTop
            }
        }
    }
    MouseArea{
        id: mouseArea
        hoverEnabled: true
        anchors.fill: parent
        onClicked: {
            mainStack.push(openedChatView)
        }
    }
}
