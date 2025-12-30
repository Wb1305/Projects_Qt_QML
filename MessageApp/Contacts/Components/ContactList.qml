import QtQuick 2.15
import QtQuick.Layouts
pragma ComponentBehavior: Bound


                          Item {
    height: parent.height * 0.85
    width: parent.width
    anchors.bottom: parent.bottom
    Rectangle{
        anchors.fill: parent
        color: "#141414"
        opacity: 0.5
        radius: 40
    }
    Rectangle{
        id: notch
        width: parent.width * 0.1
        height: 5
        color: "#5E6777"
        anchors.horizontalCenter: parent.horizontalCenter
        anchors.top: parent.top
        anchors.topMargin: 5
        radius: 20
    }

    Item{
        anchors{
            fill: parent
            top: notch.bottom
            margins: 20
        }
        RowLayout{
            id: titleLayout
            width: parent.width
            Text{
                text: "Recent Chat"
                font.pointSize: 20
                font.bold: true
                opacity: 0.75
                color: "white"
            }
        }
        ListView{
            id: contactListView
            anchors{
                top: titleLayout.bottom
                topMargin: 20
                bottom: parent.bottom
            }
            width: parent.width
            spacing: 18
            clip: true
            model: 10
            delegate: ContactDelegate{
                width: contactListView.width
                height: 60
                // index: index
            }

        }
    }
}

