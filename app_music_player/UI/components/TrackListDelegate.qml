import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    height: 65
    color: "transparent" // Trong suốt mặc định

    // Hiệu ứng hover
    states: State {
        name: "hovered"
        when: mouseArea.containsMouse
        PropertyChanges { target: backgroundRect; color: "#15FFFFFF" }
    }
    Rectangle { id: backgroundRect; anchors.fill: parent; color: "transparent"; radius: 5 }
    MouseArea { id: mouseArea; anchors.fill: parent; hoverEnabled: true }

    RowLayout {
        anchors.fill: parent
        anchors.leftMargin: 10; anchors.rightMargin: 10
        spacing: 15

        // Cột 1: Số thứ tự hoặc icon Play
        Text {
            text: index + 1
            color: Constants.textSecondary
            Layout.preferredWidth: 30
            horizontalAlignment: Text.AlignHCenter
        }

        // Ảnh nhỏ
        Rectangle { width: 45; height: 45; color: "#333"; radius: 4 }

        // Cột 2: Title & Artist
        ColumnLayout {
            Layout.fillWidth: true
            spacing: 4
            Text { text: model.title; color: model.isActive ? Constants.accent : Constants.textPrimary; font.bold: true; elide: Text.ElideRight }
            Text { text: model.artist; color: Constants.textSecondary; font.pixelSize: 12; elide: Text.ElideRight }
        }

        // Cột 3: Album
        Text {
            text: model.album
            color: Constants.textSecondary
            Layout.preferredWidth: 180
            elide: Text.ElideRight
        }

        // Cột 4: Date Added
        Text {
            text: model.date
            color: Constants.textSecondary
            Layout.preferredWidth: 120
        }

        // Cột 5: Time
        Text {
            text: model.time
            color: Constants.textSecondary
            Layout.preferredWidth: 50
            horizontalAlignment: Text.AlignRight
        }
    }
}
