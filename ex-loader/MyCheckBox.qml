import QtQuick

Item {

    property string textOption: "Option..."
    signal checked(bool checkValue)

    width: checkImg.width + textItem.width
    height: checkImg.height

    Image {
        id: checkImg
        source: toggleArea.isChecked ?  "./assets/img/checked.svg" : "./assets/img/unchecked.svg"
        anchors.verticalCenter: parent.verticalCenter
    }

    Text{
        id: textItem
        anchors{
            left: checkImg.right
            leftMargin: 4
            verticalCenter: checkImg.verticalCenter
            // margins: 2
        }
        // text:"Option 1"
        text: parent.textOption
        font.pixelSize: checkImg.height*2/3
    }

    MouseArea{
        id: toggleArea
        property bool isChecked : false
        anchors.fill: checkImg
        onClicked: {
            isChecked = !isChecked
            parent.checked(isChecked)
        }
    }

}
