import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15

Rectangle {
    height: 60
    color: "transparent"

    RowLayout {
        anchors.fill: parent
        spacing: 12

        // Ảnh nhỏ tròn
        Rectangle {
            width: 45; height: 45; radius: 22.5
            color: "#555"
            // Image { ... }
        }

        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4
            Text { text: model.name; color: Constants.textPrimary; font.bold: true; font.pixelSize: 13 }
            Text { text: model.type; color: Constants.textSecondary; font.pixelSize: 11 }
        }

        // Nút đóng (X)
        Text {
            text: "✕"
            color: Constants.textSecondary
            font.pixelSize: 14
            MouseArea { anchors.fill: parent; cursorShape: Qt.PointingHandCursor }
        }
    }
}
