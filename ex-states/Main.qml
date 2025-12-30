import QtQuick

Window {
    width: rectroot.width
    height: rectroot.height
    visible: true
    title: qsTr("Example State - Transition")

    Rectangle{
        id: rectroot
        width: 200
        implicitHeight: col.implicitHeight
        color: "white"

        Column{
            id: col
            width: parent.width
            anchors.horizontalCenter: parent.horizontalCenter
            spacing: 15

            Rectangle{
                id: redLight
                width: 100
                height: 100
                radius: 50
                color: "red"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Rectangle{
                id: yellowLight
                width: 100
                height: 100
                radius: 50
                color: "yellow"
                anchors.horizontalCenter: parent.horizontalCenter
            }
            Rectangle{
                id: greenLight
                width: 100
                height: 100
                radius: 50
                color: "green"
                anchors.horizontalCenter: parent.horizontalCenter
            }
        }

        states: [
            State {
                name: "stopState"
                PropertyChanges {
                    redLight.color: "red"
                    yellowLight.color: "lightgray"
                    greenLight.color: "lightgray"
                }
            },
            State {
                name: "waitState"
                PropertyChanges {
                    redLight.color: "lightgray"
                    yellowLight.color: "yellow"
                    greenLight.color: "lightgray"
                }
            },
            State {
                name: "driveState"
                PropertyChanges {
                    redLight.color: "lightgray"
                    yellowLight.color: "lightgray"
                    greenLight.color: "green"
                }
            }
        ]

        state: "stopState"

        Timer{
            interval: 1000
            repeat: true
            running: true
            onTriggered: {
                var states = ["stopState", "waitState", "driveState"]
                var nextIndex = (states.indexOf(parent.state)+1) % states.length
                parent.state= states[nextIndex]
            }
        }

        // transitions: [
        //     Transition {
        //         from: "stopState"
        //         to: "waitState"
        //         // reversible: true
        //         PropertyAnimation{
        //             targets: [redLight, yellowLight]
        //             properties: "color"
        //             duration: 1000
        //         }
        //     },
        //     Transition {
        //         from: "waitState"
        //         to: "driveState"
        //         PropertyAnimation{
        //             targets: [yellowLight, greenLight]
        //             properties: "color"
        //             duration: 500
        //         }
        //     },
        //     Transition {
        //         from: "driveState"
        //         to: "stopState"
        //         PropertyAnimation{
        //             targets: [greenLight, redLight]
        //             properties: "color"
        //             duration: 500
        //         }
        //     }

        // ]
        transitions: [
            Transition {
                from: "*"; to: "*"
                reversible: true
                PropertyAnimation {
                    targets: [redLight, yellowLight, greenLight]
                    properties: "color"; duration: 500
                }
            } ]
    }

}
