import QtQuick

Window {
    width: 400
    height: 300
    visible: true
    title: qsTr("Example Focus")

    Rectangle{
        id: rec1
        width: 400
        height: 150
        color: "white"
        Column{
            id: col
            anchors.verticalCenter: parent.verticalCenter
            spacing: 20
            width: rec1.width - 20
            MyInputField{
                id: fistname
                title: "FistName: "

                anchors{
                    left: parent.left
                    right: parent.right
                    // top: parent.top
                    leftMargin:10
                    rightMargin:10
                }
                KeyNavigation.down: lastname

            }
            MyInputField{
                id: lastname
                title: "LastName: "
                KeyNavigation.up: fistname
                anchors{
                    left: parent.left
                    right: parent.right
                    // top: fistname.bottom
                    leftMargin:10
                    rightMargin:10
                }
            }
        }

    }

}
