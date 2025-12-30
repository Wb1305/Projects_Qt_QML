import QtQuick 2.15
import QtQuick.Layouts

Item {
    anchors{
        left: parent.left
        right: parent.right
        top: parent.top
        bottom: chatBody.top
        leftMargin: 10
        rightMargin: 10
        topMargin: 10
        bottomMargin: 5
    }

    // Rectangle{
    //     anchors.fill: parent
    //     color: "black"
    // }

    RowLayout{
        anchors.fill: parent
        spacing: 8
        //previus button
        Rectangle{
            Layout.preferredWidth: parent.height*0.9
            Layout.preferredHeight: parent.height* 0.9
            color: "#5E6777"
            radius: parent.height/2
            clip: true
            Layout.alignment: Qt.AlignVCenter
            Image{
                source: "../../Assets/Images/previous2.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
            }
            MouseArea{
                anchors.fill: parent
                onClicked:{
                    mainStack.pop()
                }
            }
        }
        //infor user
        Rectangle{
            Layout.preferredWidth: parent.height
            Layout.preferredHeight: parent.height
            radius: width/2
            color: "#5E6777"
            clip: true
            Image {
                id: profileImg
                source: "../../Assets/Images/avatar.jpg"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
            }

        }
        // content
        ColumnLayout{
            Layout.fillWidth: true
            Layout.preferredHeight: parent.height
            Layout.leftMargin: 8
            spacing: 2
            // Layout.topMargin: 5

            Text{
                text: "UserName"
                font.pointSize: 13
                font.bold: true
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "white"
                opacity: 0.9
                // verticalAlignment: Qt.AlignTop
            }
            Text{
                text:"online"
                font.pointSize: 10
                // font.bold: true
                Layout.fillWidth: true
                Layout.fillHeight: true
                color: "white"
                opacity: 0.6
                // verticalAlignment: Qt.AlignBottom
            }
        }
        Rectangle{
            id: menuChatButton
            Layout.preferredWidth: parent.height * 0.9
            Layout.preferredHeight: parent.height * 0.9
            // color: "#5E6777"
            color: "transparent"
            // radius: parent.height/2
            Layout.alignment: Qt.AlignVCenter // Căn chỉnh chiều dọc của nút
            Image{
                source: "../../Assets/Images/menu.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
            }
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    console.log("Another button clicked!")
                }
            }
        }
    }
}

