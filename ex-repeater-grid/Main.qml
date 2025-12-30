import QtQuick

Window {
    width: 400
    height: 400
    visible: true
    title: qsTr("Example repeater - grid")

    Component{
        id: rectcomp

        Rectangle{
            width: 50; height: 50
            color: "lightgreen"
            Text {
                anchors.centerIn: parent
                text: index
                font.pointSize: 20
            }
        }
    }

    Grid {
        x: 5; y: 5
        rows: 5; columns: 5; spacing: 10

        Repeater {
            id: repeaterID
            model: 24
            delegate: rectcomp
        }
    }
}
