import QtQuick

Window {
    width: 300
    height: 300
    visible: true
    title: qsTr("Example ListView")

    Rectangle{
        id: root
        width: 300
        height: 300

        ListModel{
            id: contactModel
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "BBB"; number: "3322"}
            ListElement{name: "AAA"; number: "1122"}
            ListElement{name: "BBB"; number: "3322"}
        }

        Component{

            id: contactDelegate
            Rectangle{
                id: rec
                width: 300
                implicitHeight: col.implicitHeight
                anchors.bottomMargin: 10

                color: ListView.isCurrentItem ? "lightblue":"white"

                Column{
                    id: col
                    anchors.horizontalCenter: parent.horizontalCenter
                    Text{
                        text: "Name: " + name
                    }
                    Text{
                        text: "Number: " + number
                    }
                }
                MouseArea{
                    anchors.fill: parent
                    onClicked: lv.currentIndex = index
                }
            }
        }

        ListView{
            id: lv
            anchors.fill: parent
            model: contactModel
            delegate: contactDelegate
            clip: true

            header: Rectangle{
                color: "blue"
                anchors{
                    left: parent.left
                    right: parent.right
                }
                height: 10
            }
            footer: Rectangle{
                color: "blue"
                anchors{
                    left: parent.left
                    right: parent.right
                }
                height: 10
            }
            preferredHighlightBegin: parent.height/2 - 15
            preferredHighlightEnd: parent.height/2 + 15
            highlightRangeMode: ListView.StrictlyEnforceRange
        }
    }
}
