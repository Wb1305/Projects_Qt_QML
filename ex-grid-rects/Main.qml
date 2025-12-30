import QtQuick

Window {
    width:grid.implicitWidth + 20
    height: grid.implicitHeight + 20
    visible: true
    title: qsTr("Example Grid")

    Grid{
        id: grid
        anchors.centerIn: parent
        columns: 3
        spacing: 2

        horizontalItemAlignment: Grid.AlignLeft
        verticalItemAlignment: Grid.AlignVCenter

        Rectangle{
            width: 50
            height: 40
            color: "red"
        }
        Rectangle{
            width: 20
            height: 30
            color: "green"
        }
        Rectangle{
            width: 50
            height: 20
            color: "blue"
        }
        Rectangle{
            width: 20
            height: 30
            color: "black"
        }
        Rectangle{
            width: 10
            height: 10
            color: "pink"
        }
        Rectangle{
            width: 20
            height: 40
            color: "yellow"
        }

    }
}
