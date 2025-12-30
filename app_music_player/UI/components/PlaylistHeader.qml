import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
// import QtGraphicalEffects 1.15 // Cần cho Gradient

Rectangle {
    height: 320
    radius: 15
    clip: true // Cắt góc bo tròn

    // Gradient nền
    gradient: Gradient {
            orientation: Gradient.Vertical // Hoặc chỉnh góc nếu muốn
            GradientStop { position: 0.0; color: "#1e4b63" }
            GradientStop { position: 1.0; color: Constants.bgContent }
        }

    RowLayout {
        anchors.fill: parent
        anchors.margins: 30
        spacing: 30

        // --- Ảnh bìa Album (Placeholder) ---
        Rectangle {
            Layout.preferredWidth: 240
            Layout.preferredHeight: 240
            color: "black"
            radius: 10
            // Image { source: "vikram_cover.jpg"; anchors.fill: parent }
            Text { text: "COVER\nIMAGE"; color: "gray"; anchors.centerIn: parent }
        }

        // --- Thông tin và Điều khiển ---
        ColumnLayout {
            Layout.fillWidth: true
            Layout.fillHeight: true
            spacing: 10

            Text { text: "Public Playlist"; color: Constants.textSecondary; font.pixelSize: 12 }
            Text {
                text: "Vikram All Songs - Pathala pathala, Title Track";
                color: Constants.textPrimary; font.bold: true; font.pixelSize: 26; wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
            Text {
                text: "Kamal Hasan Original Motion Picture 2022 Movie\nAnirudh Ravichandhiran,";
                color: Constants.textSecondary; font.pixelSize: 14; wrapMode: Text.WordWrap
                Layout.fillWidth: true
            }
            Text { text: "Indian Hits . 20,000 Likes 64 Songs , 3hr 45min"; color: Constants.textSecondary; font.pixelSize: 12 }

            Item { Layout.fillHeight: true } // Spacer đẩy control xuống

            // Thanh thời gian (Slider giả lập)
            RowLayout {
                 Layout.fillWidth: true
                 Text { text: "0:00"; color: Constants.textSecondary }
                 Rectangle {
                     Layout.fillWidth: true; height: 4; color: "#40FFFFFF"; radius: 2
                     Rectangle { width: parent.width * 0.3; height: 4; color: Constants.accent; radius: 2 }
                     Rectangle { width: 12; height: 12; radius: 6; color: Constants.accent; anchors.verticalCenter: parent.verticalCenter; x: parent.width*0.3 - 6}
                 }
                 Text { text: "3:35"; color: Constants.textSecondary }
            }

            // Các nút điều khiển (Playback Controls)
            RowLayout {
                Layout.fillWidth: true
                spacing: 20
                Text { text: "🔀"; color: Constants.textSecondary; font.pixelSize: 20 } // Shuffle
                Item { Layout.fillWidth: true } // Spacer
                Text { text: "⏮"; color: Constants.textPrimary; font.pixelSize: 30 }
                Rectangle { // Nút Play tròn
                    width: 50; height: 50; radius: 25; color: "#25FFFFFF"
                    Text { text: "▶"; color: Constants.textPrimary; font.pixelSize: 24; anchors.centerIn: parent }
                }
                Text { text: "⏭"; color: Constants.textPrimary; font.pixelSize: 30 }
                Item { Layout.fillWidth: true } // Spacer
                Text { text: "🔁"; color: Constants.textSecondary; font.pixelSize: 20 } // Repeat
                Text { text: "📺"; color: Constants.textSecondary; font.pixelSize: 20; Layout.leftMargin: 20 } // Devices
                Text { text: "☰"; color: Constants.textSecondary; font.pixelSize: 20 } // Menu list
            }
        }
    }
}
