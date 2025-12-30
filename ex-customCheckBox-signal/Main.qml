import QtQuick

Window {
    width: root.width
    height: root.height
    visible: true
    title: qsTr("My Check Box")

    Item{
        id: root
        width: 250
        height: 200

        Rectangle{
            anchors{
                top: parent.top
                left: parent.left
                right: parent.right
                bottom: parent.verticalCenter
            }
            color: "lightgray"

            MyCheckBox{
                anchors.centerIn: parent
                nameOption: "Option 1"
                onChecked: (checkValue) => {
                            checkValue ? parent.color = "lightblue" : "lightgray"
                           }
            }

        }

        Rectangle{
            anchors{
                top: parent.verticalCenter
                left: parent.left
                right: parent.right
                bottom: parent.bottom
            }
            color: "lightgray"
            MyCheckBox{
                anchors.centerIn: parent
                nameOption: "Option 2"
                onChecked: (checkValue) => {
                            checkValue ? parent.color = "lightblue" : "lightgray"
                           }
            }
        }
    }

}
