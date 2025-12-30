import QtQuick

Window {
    width: window.width
    height: window.height
    title: qsTr("Example Listview - section")
    visible: true

    Rectangle{
        id: window
        width: 300
        height: 400

        ListModel{
            id: inforModel
            ListElement{name:"alice1"; team: "A"; age: 18}
            ListElement{name:"alice2"; team: "A"; age: 20}
            ListElement{name:"alice3"; team: "A"; age: 21}
            ListElement{name:"alex"; team: "B"; age: 19}
            ListElement{name:"alice10"; team: "B"; age: 18}
            ListElement{name:"alice21"; team: "C"; age: 20}
            ListElement{name:"alice23"; team: "C"; age: 21}
            ListElement{name:"alex44"; team: "C"; age: 19}
        }

        Component{
            id: infordelegate
            Text{
                width: parent.width
                text: "Name: "+name+" - Age: "+age
                font.pointSize: 17
                MouseArea{
                    anchors.fill: parent
                    onClicked: ListView.currentIndex = index
                }
            }
        }

        ListView{
            id: lv
            model: inforModel
            delegate: infordelegate
            focus: true
            clip: true
            anchors.fill: parent
            section.property: "team"
            section.criteria: ViewSection.FullString
            section.delegate: Rectangle{
                width: parent.width
                implicitHeight: txt.implicitHeight + 10
                color: "Blue"
                Text{
                    id: txt
                    text: ListView.section
                    font.pointSize: 20
                    font.bold: true
                    anchors.centerIn: parent
                }
            }
            highlight: Rectangle{
                width: parent.width
                color: "lightblue"
            }
        }

    }

}
