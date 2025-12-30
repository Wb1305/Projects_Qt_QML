import QtQuick

Window {
    width: 500
    height: 500
    title: qsTr("Example GridView")
    visible: true

    Rectangle{
        id: window
        width: 500
        height: 500
        color: "lightblue"

        ListModel{
            id: nameModel
            ListElement{
                file: "./assets/img/rocket.png"
                name: "Rocket"
            }
            ListElement{
                file: "./assets/img/ball.png"
                name: "Ball"
            }
            ListElement{
                file: "./assets/img/checked.svg"
                name: "Checked"
            }
            ListElement{
                file: "./assets/img/book.svg"
                name: "Book"
            }
        }

        Component{
            id: nameDelegate
            Column{
                id: col
                Image{
                    id: img
                    source: file
                    width: 50
                    height: 50
                    fillMode: Image.PreserveAspectFit
                    anchors.horizontalCenter: parent.horizontalCenter
                    smooth: true
                }
                Text{
                    id: txt
                    text: name
                    font.pointSize: 13
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }

        GridView{
            id: gridview
            model: nameModel
            delegate: nameDelegate
            anchors.fill: parent
            clip: true
            focus: true
            cellWidth: 100
            cellHeight: 100
            highlight: Rectangle{
                color: "white"
                radius: 5
            }
        }
    }


}
