import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import nmpBackend 1.0

Window {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    property bool isSignedIn: false

    Backend{

    }

    ColumnLayout{
        visible: !window.isSignedIn
        anchors.centerIn: parent
        spacing: 10

        Row{
            id: userNameInput
            spacing: 5
            // height: 20
            Label{
                text:"UserName: "
            }
            TextField{
                placeholderText:"Your username"
                Layout.fillWidth: true
            }
        }
        Row{
            id: passwordInput
            // height: 20
            spacing: 5
            Label{
                text:"Password: "
            }
            TextField{
                placeholderText:"Your password"
            }
        }

        Button{
            id: signInButton
            text: "Sign In"
            Layout.fillWidth: true
            // width: 200
            // height: 40
            onClicked:{
                // window.isSignedIn = !window.isSignedIn
                // myObject.login(userNameInput.text, passwordInput.text)
            }
        }

        Label{
            id: statusLabel
            text: "Status..."
        }
    }

    ColumnLayout{
        visible: window.isSignedIn
        anchors.centerIn: parent
        Label{
            text: "Sign In Sucess"
        }
        Button{
            id: signOutButton
            Layout.fillWidth: true
            text:"Sign out"
            onClicked:{
                window.isSignedIn = !window.isSignedIn

            }
        }
    }
}
