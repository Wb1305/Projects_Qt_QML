import QtQuick

Window {
    width: 400
    height: 400
    visible: true
    title: qsTr("Hello World")

    Item {
        width: 500
        height: 500

        Column {
            anchors {
                fill: parent
                margins: 5
            }

            spacing: 3

            Repeater {
                id: repeater

                // clicking the mouse area will destroy and recreate all delegates
                model: mouseArea.pressed ? 0 : _userList.count

                delegate: Rectangle {
                    width: parent.width
                    height: 40
                    color: "lightblue"

                    Column{
                        anchors.fill: parent
                        spacing: 2
                        Text {
                            // here the invokable method is called
                            text: _userList.userAt(index).name
                        }
                        Text {
                            // here the invokable method is called
                            text: _userList.userAt(index).age
                        }
                    }
                }
            }
        }

        MouseArea {
            id: mouseArea

            anchors.fill: parent

            onPressed: {
                // trigger garbage collector to clean up all unused JavaScript objects
                gc();
            }
        }
    }
}
