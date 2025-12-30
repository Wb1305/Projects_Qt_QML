import QtQuick

Window {
    width: 500
    height: 500
    visible: true
    title: qsTr("Clock")

    Rectangle{
        id: root
        width: parent.width
        height: parent.height
        color: "lightgray"
        Item {
            property int minSide: Math.min(root.width,root.height)
            x: 10
            y:10
            width: minSide - 20
            height: minSide - 20

            scale: Math.min(width/bgr.width, height/bgr.height)
            transformOrigin: Item.TopLeft
            Image{
                id: bgr
                source: "./assets/img/background.png"
            }

            Image {
                id: smallArm
                source: "./assets/img/smallArm.png"
                x: bgr.width/2 - width/2
                y: bgr.height/2 - bgr.height/4

                transform: Rotation{
                    origin.x: smallArm.width/2
                    origin.y: bgr.height/4
                    RotationAnimation on angle{
                        from:0
                        to: 360*2
                        duration: 60000
                        loops: Animation.Infinite
                    }
                }
            }

            Image {
                id: largeArm
                source: "./assets/img/largeArm.png"
                x: bgr.width/2 - width/2
                y: bgr.height/2 - 1255

                transform: Rotation{
                    origin.x: largeArm.width/2
                    origin.y: 1255
                    RotationAnimation on angle{
                        from:0
                        to: 360*24
                        duration: 60000
                        loops: Animation.Infinite
                    }
                }
            }
        }
    }
}
