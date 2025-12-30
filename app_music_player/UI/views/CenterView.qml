import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "../components"

Rectangle {
    color: Constants.bgContent

    // Sử dụng ScrollView để cuộn toàn bộ nội dung cột giữa
    ScrollView {
        anchors.fill: parent
        anchors.margins: 30
        clip: true // Cắt nội dung tràn

        ColumnLayout {
            width: parent.width
            spacing: 25

            // Top navigation (< > +)
            RowLayout {
                spacing: 20
                Text { text: "‹"; color: Constants.textSecondary; font.pixelSize: 30 }
                Item { Layout.fillWidth: true }
                Text { text: "+"; color: Constants.textSecondary; font.pixelSize: 30 }
            }

            // Header lớn
            PlaylistHeader { Layout.fillWidth: true }

            // Tiêu đề các cột
            RowLayout {
                Layout.fillWidth: true
                Layout.leftMargin: 10; Layout.rightMargin: 10
                spacing: 15
                Text { text: "#"; color: Constants.textSecondary; Layout.preferredWidth: 30; horizontalAlignment: Text.AlignHCenter }
                Item { width: 45 } // Spacer cho ảnh
                Text { text: "TITLE"; color: Constants.textSecondary; Layout.fillWidth: true }
                Text { text: "ALBUM"; color: Constants.textSecondary; Layout.preferredWidth: 180 }
                Text { text: "DATE ADDED"; color: Constants.textSecondary; Layout.preferredWidth: 120 }
                Text { text: "🕒"; color: Constants.textSecondary; Layout.preferredWidth: 50; horizontalAlignment: Text.AlignRight }
            }
            Rectangle { Layout.fillWidth: true; height: 1; color: "#20FFFFFF" } // Đường kẻ ngang

            // Danh sách bài hát
            ListView {
                Layout.fillWidth: true
                // Chiều cao tự tính dựa trên nội dung để ScrollView bên ngoài hoạt động
                implicitHeight: contentItem.childrenRect.height
                interactive: false // Tắt scroll của chính nó, dùng scroll ngoài
                spacing: 5

                model: ListModel {
                    ListElement { title: "Pathala Pathala Songs"; artist: "Anirudh Ravichandhiran, Kamal"; album: "Vikram original songs"; date: "May 25, 2022"; time: "3:31"; isActive: true }
                    ListElement { title: "Vikram Title Songs"; artist: "Anirudh Ravichandhiran"; album: "Vikram original songs"; date: "May 25, 2022"; time: "3:39" }
                    ListElement { title: "Wasted Songs"; artist: "Anirudh Ravichandhiran"; album: "Vikram original songs"; date: "May 25, 2022"; time: "3:05" }
                    ListElement { title: "Vikram Bgm Songs"; artist: "Anirudh Ravichandhiran"; album: "Vikram original songs"; date: "May 25, 2022"; time: "3:00" }
                     // Thêm data để test scroll...
                    ListElement { title: "Another Track 1"; artist: "Artist Name"; album: "Album Name"; date: "Jun 01, 2022"; time: "4:10" }
                    ListElement { title: "Another Track 2"; artist: "Artist Name"; album: "Album Name"; date: "Jun 01, 2022"; time: "2:50" }
                }

                delegate: TrackListDelegate { width: ListView.view.width }
            }
        }
    }
}
