import QtQuick
import QtQuick.Controls

Window {
    width: 350
    height: 600
    visible: true
    title: qsTr("Message App")

    StackView{
        id: mainStackView
        anchors.fill: parent
        initialItem: loginForm
    }

    // Loader{
    //     id: mainLoader
    //     anchors.fill: parent
    //     source: "./MainWindow.qml"
    // }

    LoginForm{
        id: loginForm
        stackView: mainStackView
    }

}
