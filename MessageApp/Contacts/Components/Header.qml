import QtQuick 2.15
import QtQuick.Layouts

Item {
    id: headerRoot
    anchors{
        top: parent.top
        left: parent.left
        right: parent.right
        margins: 14
        bottom: contactList.top
    }

    RowLayout{
        anchors{
            fill: parent
            margins: 8
            topMargin: 10
            bottomMargin: 24
        }
        spacing: 10
        ColumnLayout{
            id: wellcomingLayout
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 0
            Text{
                text: "Wellcome, "
                color: "gray"
                font.pointSize: 10
                opacity: 0.4
                font.bold: true
                Layout.topMargin: 4
            }

            Text{
                text: "NameUser"
                color: "gray"
                font.pointSize: 15
                opacity: 0.8
                font.bold: true
                lineHeight: 0.5
            }

        }

        // search button
        Rectangle{
            id: searchButton
            Layout.preferredWidth: parent.height + 5
            Layout.preferredHeight: parent.height + 5
            color: "transparent"
            // border.color: "white"
            radius: 100 // Bo góc để tạo hình tròn cho nút
            Layout.alignment: Qt.AlignVCenter // Căn chỉnh chiều dọc của nút

            Image{
                source: "../../Assets/Images/search.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectCrop
            }

            MouseArea {
                anchors.fill: parent
                onClicked: {
                    console.log("Search clicked!")
                }
            }
        }

        // another bubtton

        Rectangle{
            id: menuButton
            Layout.preferredWidth: parent.height + 5
            Layout.preferredHeight: parent.height + 5
            color: "transparent"
            // border.color: "white"
            radius: 100 // Bo góc để tạo hình tròn cho nút
            Layout.alignment: Qt.AlignVCenter // Căn chỉnh chiều dọc của nút
            Image{
                source: "../../Assets/Images/menu.png"
                anchors.fill: parent
                fillMode: Image.PreserveAspectFit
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
