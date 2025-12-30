import QtQuick 2.15

Item{

    anchors.fill: parent
    Rectangle{
        color: "transparent"
        // color: "red"
        anchors.fill: parent
        radius: mainWindow.radius
        // clip: true
        Image {
            id: backgroundImg
            source: "../../Assets/Images/background.png"
            anchors.fill: parent
            fillMode: Image.PreserveAspectCrop
            asynchronous: true

            // layer.enabled: true
            // layer.effect:
        }
    }
}

