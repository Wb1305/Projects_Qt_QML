import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "../components"

Rectangle {
    color: Constants.bgSidebarRight

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 25

        // Header & Search bar
        RowLayout {
            Layout.fillWidth: true
            Text { text: "‹"; color: Constants.textSecondary; font.pixelSize: 24 }
            Text { text: "›"; color: Constants.textSecondary; font.pixelSize: 24; Layout.leftMargin: 10 }
            Item { Layout.fillWidth: true } // Spacer
        }

        // Thanh tìm kiếm
        Rectangle {
            Layout.fillWidth: true
            height: 40
            radius: 20
            color: Constants.textPrimary // Nền trắng
            RowLayout {
                anchors.fill: parent
                anchors.leftMargin: 15; anchors.rightMargin: 15
                Text { text: "🔍"; color: Constants.bgMain }
                TextField {
                    Layout.fillWidth: true
                    placeholderText: "Search all songs"
                    background: null // Xóa nền mặc định của TextField
                    color: Constants.bgMain
                    font.pixelSize: 14
                }
            }
        }

        Text { text: "Trending Now India"; color: Constants.textPrimary; font.bold: true; font.pixelSize: 16 }

        // Danh sách Trending
        ListView {
            Layout.fillWidth: true
            Layout.fillHeight: true
            clip: true
            spacing: 15
            ScrollBar.vertical: ScrollBar { active: true } // Thanh cuộn

            model: ListModel {
                ListElement { name: "Jason derulo songs"; type: "Playlist" }
                ListElement { name: "Kesariya songs"; type: "Playlist" }
                ListElement { name: "Unstoppable songs"; type: "Playlist" }
                ListElement { name: "Jhoom songs"; type: "Playlist" }
                ListElement { name: "Darshana songs"; type: "Playlist" }
                ListElement { name: "Oo antava songs"; type: "Playlist" }
                // Thêm data để test scroll
                ListElement { name: "Arabic Kuthu songs"; type: "Playlist" }
                ListElement { name: "Saami saami songs"; type: "Playlist" }
            }
            delegate: TrendingDelegate { width: ListView.view.width }
        }
    }
}
