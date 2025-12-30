import QtQuick

Window {
    width: window.width
    height: window.height
    visible: true
    title: qsTr("Spring Animation")


    Rectangle{
        id: window
        width: 400
        height: 400
        color: "lightblue"

        Rectangle{
            id: subrect
            width: 50
            height: 50
            color: "red"
            x: 200
            y: 200

            Behavior on x {
                SpringAnimation{
                    spring: 2
                    damping: 0.3
                }
            }
            Behavior on y {
                SpringAnimation{
                    spring: 2
                    damping: 0.3
                }
            }
        }
    }
    MouseArea{
        anchors.fill: parent
        onClicked: function(mounse){
            subrect.x = mounse.x - subrect.width/2
            subrect.y = mounse.y - subrect.height/2
        }

    }
}
