import QtQuick

Window {
    width: 500
    height: 500
    visible: true
    title: qsTr("Hello World")

    Rectangle{
        id: rec
        property bool isClicked: false
        width: 400
        height: 400
        // color: myColorVal.getColorVal()
        color: myClass.getColorVal()
        anchors.centerIn: parent
        MouseArea{
            id: area
            anchors.fill: parent
            onClicked: {
                myClass.setColorVal("blue")
                // myColor.setColorVal("blue")
            }
        }
    }
}
