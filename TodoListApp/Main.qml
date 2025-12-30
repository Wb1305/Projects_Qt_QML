pragma ComponentBehavior: Bound
import QtQuick
import QtQuick.Controls
// import QtQuick.Layouts
import CustomModel 1.0

Window {
    id: window
    width: 600
    height: 400
    visible: true
    title: qsTr("My Todo List")

    TodoModel{
        id: myModel
        filePath: "./saveFile.json"
    }

    // ListModel{
    //     id: myModel
    //     ListElement{
    //         content: "abcd"
    //         isDone: true
    //     }
    //     ListElement{
    //         content: "hello"
    //         isDone: true
    //     }
    //     ListElement{
    //         content: "kkkkkk"
    //         isDone: false
    //     }

    // }

    Component{
        id: myModelDelegate
        Row{
            width: window.width

            required property bool isDone
            required property string content
            required property var index
            anchors{
                left: parent.left
                right: parent.right
                margins: 20
            }
            TextField{
                text: parent.content
                width: parent.width - 200
            }
            CheckBox{
                checked: parent.isDone

            }

            // Button{

            //     text: "Save"
            //     onClicked:{
            //         myModel.saveToFile()
            //     }
            // }

            Button{
                text: "Remove"
                onClicked:{
                    myModel.removeItem(parent.index)
                }

            }
        }
    }

    ListView{
        id: myTodoList
        anchors.fill: parent
        model: myModel
        spacing: 20
        header: Row{
            // spacing: 20
            Button{

                text: "Append/Add"
                onClicked:{
                    // myModel.append({
                    //                 "content": "",
                    //                 "isDone": false
                    //                })
                    myModel.addItem()
                }
            }
            Button{

                text: "Save"
                onClicked:{
                    myModel.saveToFile()
                }
            }

        }
        delegate: myModelDelegate


    }

}
