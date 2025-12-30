import QtQuick
// import "./LineEdit.qml"
Window {
    width: window.width
    height: window.height
    title: qsTr("Loader")
    visible: true

    Rectangle{
        id: window
        width: 300
        height: 300
        color: "lightblue"

        Component {
            id: lineEditcomp
            LineEdit{
                text:"Hello"
                onReturnPressed: function(text){
                    text2.text = "Return Pressed: "+ text
                }
            }
        }
        Loader{
            id: loader
            sourceComponent: lineEditcomp
            anchors{
                left: parent.left
                right: parent.right
                top: parent.top
                margins: 10
            }
        }

        Loader{
            id: loader2
            source: "MyCheckBox.qml"
            anchors{
                left: parent.left
                right: parent.right
                top: loader.bottom
                margins: 10
            }
        }

        Text{
            id: text1
            text: "Binding: " + (loader.item ? loader.item.text : " ")
            anchors{
                left: parent.left
                right: parent.right
                top: loader2.bottom
                margins: 10
            }
        }

        Text{
            id: text2
            text: ""
            anchors{
                left: parent.left
                right: parent.right
                top: text1.bottom
                margins: 10
            }
        }
    }
}


