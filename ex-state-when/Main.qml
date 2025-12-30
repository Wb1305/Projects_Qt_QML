import QtQuick

Window {
    width: 250
    height: 50
    visible: true
    title: qsTr("State - When")

    Rectangle{
        id: root
        width: 250
        height: 50
        color: "lightgray"

        TextInput{
            id: textInput
            anchors{
                left: parent.left
                leftMargin: 5
                verticalCenter: parent.verticalCenter
            }
            text: "Enter text ..."
            font.pointSize: 20
        }

        Image {
            id: imgClear
            source: "./assets/img/clear.png"
            scale: 0.4
            anchors{
                right: parent.right
                margins: 5
                verticalCenter: parent.verticalCenter
            }

            MouseArea{
                anchors.fill: parent
                onClicked: textInput.text = ""
            }
        }

        states: [
            State {
                name: "with text"
                when: textInput.text !== ""
                PropertyChanges {
                    imgClear.opacity: 1
                }
            },
            State {
                name: "without text"
                when: textInput.text == ""
                PropertyChanges {
                    imgClear.opacity: 0.25
                    textInput.focus: true
                }
            }
        ]
    }

}
