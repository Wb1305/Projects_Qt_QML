import QtQuick
// import QtQuick.Layouts
import QtQuick.Controls

pragma ComponentBehavior: Bound
                          Window {
    width: 500
    height: 500
    title: qsTr("Example GridView")
    visible: true

    Rectangle {
        width: 400
        height: 400
        color: "lightblue"

        Text {
            anchors.centerIn: parent
            text: "Click to add Rectangle"
            font.pointSize: 20
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    // Tạo một Rectangle mới động
                    var newRect = Qt.createQmlObject(
                                'import QtQuick 2.15; Rectangle { width: 100; height: 100; color: "red"; }',
                                parent
                                );
                    newRect.x = Math.random() * parent.width;  // Đặt vị trí ngẫu nhiên
                    newRect.y = Math.random() * parent.height;
                }
            }
        }
    }


}
