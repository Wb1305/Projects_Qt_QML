import QtQuick 2.15
import QtQuick.Layouts
import QtQuick.Controls

Item {
    width: parent.width - 40
    height: parent.height / 4
    anchors.centerIn: parent
    property var stackView
    ColumnLayout{
        id: contentLoginForm
        property var stackView: parent.stackView
        // Layout.fillWidth: true
        // Layout.fillHeight: true
        anchors.fill: parent
        spacing: 8
        TextField{
            placeholderText: "Enter your Usernam..."
            Layout.fillWidth: true
            Layout.preferredHeight: 40
        }
        TextField{
            placeholderText: "Enter your Password..."
            Layout.fillWidth: true
            Layout.preferredHeight: 40
        }

        Button{
            text: "Login"
            Layout.preferredWidth: parent.width - 40
            Layout.alignment: Qt.AlignHCenter
            onClicked:{
                parent.stackView.push("MainWindow.qml")
            }
        }
    }
    // Button{
    //     id: loginBtn
    //     anchors.top: contentLoginForm.bottom
    //     anchors.topMargin: 18
    //     anchors.horizontalCenter: parent.horizontalCenter
    //     text: "Login"
    //     Layout.preferredWidth: parent.width - 40
    //     onClicked: {
    //         parent.stackView.push("MainWindow.qml")
    //     }
    // }
}
