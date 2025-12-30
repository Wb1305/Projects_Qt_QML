import QtQuick
import QtQuick.Layouts
import QtQuick.Controls


Item {

    width: 400
    height: 300
    ColumnLayout{
        anchors.fill: parent
        anchors.margins: 10

        RowLayout{
            Layout.alignment: Qt.AlignTop
            Label{
                text: "Filename: "
            }
            TextField{
                Layout.fillWidth: true
            }
        }
        RowLayout{
            Layout.alignment: Qt.AlignRight | Qt.AlignBottom
            Button{
                text: "OK"
            }
            Button{
                text: "Cancel"
            }
        }
    }

}
