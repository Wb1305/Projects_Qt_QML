import QtQuick

Window {
    width: window.width
    height: window.height
    visible: true
    title: qsTr("EX - ANIMATION")

    Rectangle{
        id: window
        width: 400
        height: 400
        color: "lightgray"
        property bool ismoved: false

        Rectangle{
            id: subrect
            width: 100
            height: 100
            x: 300
            y:300
            color: "red"
            // NumberAnimation on x {
            //     from:0
            //     to: 150
            //     duration: 500
            // }
        }
        NumberAnimation {
            id: numanim
            target: subrect
            properties: "x,y"
            to: 150
            // running: true
            duration: 1000
        }


        ColorAnimation {
            id: coloranim
            target: subrect
            property: "color"
            from: window.ismoved ? "white" : "black"
            to:window.ismoved ? "black" : "white"
            duration: 1000
            // running: true
        }

        RotationAnimation {
            id: rotanima
            target: subrect
            from: window.ismoved ? 0 : 45
            to: window.ismoved ? 45 : 0
            direction: RotationAnimation.Shortest
            duration: 1000
            // running: true
        }

        MouseArea{
            anchors.fill: parent
            onClicked: {
                numanim.to = (subrect.x == 150 ? 0 : 150)
                numanim.running = true
                coloranim.running = true
                rotanima.running = true
                window.ismoved = !window.ismoved
            }

        }
    }

}
