import QtQuick 2.15
import QtQuick.Layouts 1.15

Rectangle {
    id: root
    height: 45
    color: "transparent"
    property string text: "Menu Item"
    property string iconSource: "♫" // Dùng ký tự thay icon ảnh tạm thời
    property bool isActive: false

    RowLayout {
        anchors.fill: parent
        spacing: 15

        // Thanh chỉ thị Active màu trắng
        Rectangle {
            Layout.preferredWidth: 4
            Layout.preferredHeight: 24
            color: root.isActive ? Constants.accent : "transparent"
            radius: 2
        }

        // Icon Placeholder
        Text {
            text: root.iconSource
            color: root.isActive ? Constants.textPrimary : Constants.textSecondary
            font.pixelSize: 20
             Layout.preferredWidth: 24
             horizontalAlignment: Text.AlignHCenter
        }

        Text {
            text: root.text
            color: root.isActive ? Constants.textPrimary : Constants.textSecondary
            font.family: Constants.mainFont
            font.weight: root.isActive ? Font.Bold : Font.Normal
            Layout.fillWidth: true
        }
    }
}
