import QtQuick

Window {
    width: rectroot.width
    height: rectroot.height
    visible: true
    title: qsTr("Form Input")
    Rectangle{
        id: rectroot
        width: 400
        height: 200
        color: "lightblue"

        EditInput{
            id: editInput
            width: 300
            height: 50

            // radius: 4
            // smooth: true
            // clip: true

            anchors{
                // top: parent.top
                horizontalCenter: parent.horizontalCenter
                verticalCenter: parent.verticalCenter
            }

            // TextInput{
            //     anchors.fill: parent
            //     anchors.margins: 2
            //     id: textInput
            //     text: "Enter text..."
            //     font.pixelSize: parent.height/2
            //     // opacity: focus ? "black": "gray"
            // }
        }

        Text{
            anchors{
                top: editInput.bottom
                topMargin: 5
                left: parent.left
                leftMargin: 16
            }
            text: "Summary: "+ editInput.text
            font.pixelSize: 20
        }

        Image {
            id: imgClear
            source: "./assets/img/clear.png"
            scale: 0.4
            anchors{
                verticalCenter: editInput.verticalCenter
                left: editInput.right
                rightMargin: 6
            }
            opacity: editInput.text === "" ? 0.2 : 1.0
            MouseArea{
                anchors.fill: parent
                onClicked: editInput.text = ""
            }
        }
    }
}
