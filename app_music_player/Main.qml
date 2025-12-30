// Main.qml
import QtQuick 2.15
import QtQuick.Window 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "UI/views"
import "UI/components"

Window {
    width: 1400
    height: 900
    visible: true
    title: "Vikram Music Player"
    color: Constants.bgMain

    RowLayout {
        anchors.fill: parent
        spacing: 0

        // --- CỘT TRÁI (Left Sidebar) ---
        LeftSidebar {
            Layout.preferredWidth: 240
            Layout.fillHeight: true
        }

        // --- CỘT GIỮA (Main Content) ---
        CenterView {
            Layout.fillWidth: true
            Layout.fillHeight: true
        }

        // --- CỘT PHẢI (Right Sidebar) ---
        RightSidebar {
            Layout.preferredWidth: 280
            Layout.fillHeight: true
        }
    }
}
