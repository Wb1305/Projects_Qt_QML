import QtQuick 2.0
import QtQuick.Layouts
import QtQuick.Controls

Item {
    width: 600
    height: 400

    GridLayout{
        anchors.fill: parent
        anchors.margins: 5
        columnSpacing: 10
        columns: 3

        Button{
            text:"One"
            Layout.fillWidth: true
        }
        Button{
            text:"Two"
            Layout.fillWidth: true
        }
        Button{
            text:"Three"
            Layout.fillWidth: true
        }
        Button{
            text:"Four"
            Layout.fillWidth: true
        }

        Button{
            text:"Five"
            Layout.column: 2
            Layout.row: 1
            Layout.fillWidth: true
        }


        Label{
            // Layout.column: 0
            text: "Filename"
        }
        TextField{
            Layout.columnSpan: 2
            Layout.fillWidth: true
            Layout.preferredWidth: parent.width/3 - 100
            clip: true
            wrapMode: TextEdit.Wrap
            placeholderText: "File name..."
        }


        Label{
            text: "Content"
        }
        TextArea{
            Layout.columnSpan: 2
            Layout.rowSpan: 4
            Layout.fillWidth: true
            Layout.fillHeight: true
            background: Rectangle{
                color: "lightgray"
                radius: 5
                border.color: "black"
            }
            clip: true
            wrapMode: TextEdit.Wrap
            placeholderText: "Start typing here..."
            Layout.preferredWidth: parent.width/3 - 100

        }
        Button{
            text:"Send"
            Layout.column: 0
            Layout.row: 7
        }

    }
}
