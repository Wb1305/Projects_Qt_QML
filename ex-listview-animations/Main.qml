import QtQuick

Window {
    width: 300
    height: 400
    visible: true
    title: qsTr("Example Listview animations")

    Rectangle{
        id: window
        width: 300
        height: 400

        ListModel{
            id: inforModel
            ListElement{ name: "Henrry" }
            ListElement{ name: "Jonh" }
            ListElement{ name: "Alex" }
            ListElement{ name: "Jonh1" }
            ListElement{ name: "Heny" }
            ListElement{ name: "Jon" }
        }

        Component{
            id: inforDelegate
            Text{
                id: txt
                text: "Name: " + name
                font.pointSize: 17

                MouseArea{
                    anchors.fill: parent
                    onClicked: inforModel.insert(index, {name: "Item #"+ inforModel.count})
                }
            }
        }

        ListView{
            id: lvInfor
            model: inforModel
            delegate: inforDelegate
            clip: true
            focus: true
            anchors.fill: parent

            populate: Transition{
                NumberAnimation{
                    properties: "x,y"
                    duration: 500
                }
            }

            add: Transition{
                PropertyAction{ property: "transformOrigin"; value: Item.TopLeft; }
                NumberAnimation{ property: "opacity"; from: 0; to: 1; duration: 200 }
                NumberAnimation{ property: "scale"; from: 0; to: 1; duration: 200 }
            }

        }
    }

}
