import QtQuick 2.0
import QtQuick.Controls 2.5
import QtQuick.Layouts
// import QtQuick.Controls.Styles

Window{
    width: 800
    height: 500
    visible: true
    title: qsTr("Example Quick Layout")

    Item{
        width: parent.width
        height: parent.height

        TabBar{
            id: tabbar
            width: parent.width
            TabButton{
                width: 100
                text: "Page 1"
                onClicked: stacklayout.currentIndex = 0
            }
            TabButton{
                width: 100
                text: "Page 2"
                onClicked: stacklayout.currentIndex = 1
            }

        }
        StackLayout{
            id: stacklayout
            anchors{
                left: parent.left
                right: parent.right
                top: tabbar.bottom
                margins: 5
            }
            Loader{ source: "ResizeAndAlignPage.qml" }
            Loader{ source: "GridPage.qml" }
        }
    }

}
