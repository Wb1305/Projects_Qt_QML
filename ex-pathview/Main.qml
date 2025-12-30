import QtQuick

Window {
    width: 250
    height: 200
    visible: true
    title: qsTr("Example PathView")

    Rectangle{
        id: window
        width: 250
        height: 200
        color: "lightgray"

        ListModel{
            id: nameModel
            ListElement{
                path: "./assets/img/rocket.png"
                name: "Rocket"
            }
            ListElement{
                path: "./assets/img/ball.png"
                name: "Ball"
            }
            ListElement{
                path: "./assets/img/checked.svg"
                name: "Checked"
            }
            ListElement{
                path: "./assets/img/book.svg"
                name: "Book"
            }
        }

        Component{
            id: nameDelegate



            Column{
                id: col
                opacity: PathView.isCurrentItem ? 1:0.5
                scale: PathView.isCurrentItem? 1: 0.5

                required property url path
                required property string name

                Image{
                    id: img
                    source: col.path
                    width: 50; height: 50;
                    fillMode: Image.PreserveAspectFit
                    smooth: true
                    anchors.horizontalCenter: parent.horizontalCenter
                }
                Text{
                    id: txt
                    text: col.name
                    anchors.horizontalCenter: parent.horizontalCenter
                }
            }
        }

        PathView{
            id: pathview
            model: nameModel
            delegate: nameDelegate
            anchors.fill: parent
            clip: true
            focus: true
            path: Path{
                startX: 120; startY: 100
                PathQuad{
                    x: 125
                    y: 25
                    controlX: 260
                    controlY: 75
                }
                PathQuad{
                    x: 125
                    y: 100
                    controlX: -20
                    controlY: 75
                }
            }

            Keys.onLeftPressed: decrementCurrentIndex()
            Keys.onRightPressed: incrementCurrentIndex()
        }

    }
}
