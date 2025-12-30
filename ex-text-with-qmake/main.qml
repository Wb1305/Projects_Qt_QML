import QtQuick
import QtQuick.Controls
import nmpBackend 1.0


Window {
    id: window
    width: 640
    height: 480
    visible: true
    title: qsTr("Hello World")

    property bool isSignedIn: false

    Backend{
        id: myBackend
        onLoginSuccess:{
            console.log("onLoginSuccess")
            window.isSignedIn = true
            myBackend.status = ""
        }
        onLoginFail:{
            console.log("onLoginFail")
            window.isSignedIn = false
            //            myBackend.status = ""
        }
    }

    Column{
        visible: !window.isSignedIn
        anchors.centerIn: parent
        spacing: 10
        TextField{
            id: userNameInput
            placeholderText: "user name"
            width: parent.width
        }
        TextField{
            id: passwordInput
            placeholderText: "password"
            echoMode: TextInput.Password
            width: parent.width
        }
        Button{
            id: signInBUtton
            text: "Sign in"
            width: 200
            height: 80
            onClicked: {
                //                root.isSignedIn = true
                myBackend.login(userNameInput.text, passwordInput.text)
                console.log("button is clicked")
            }
        }
        Label{
            id: statusLabel
            text: myBackend.status
        }

    }
    Column{
        visible: window.isSignedIn
        anchors.centerIn: parent
        Label{
            text: "Sign in sucess"
        }
        Button{
            id: signOutButton
            width: 200
            height: 80
            text: "Sign out"
            onClicked: {
                window.isSignedIn = false
            }
        }
    }

}
