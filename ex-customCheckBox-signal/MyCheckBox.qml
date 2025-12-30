import QtQuick

Item {

    property string nameOption: "Option ... "
    signal checked(bool checkValue)

    width: checkImg.width + textInput.width
    height: checkImg.height

    Image{

        id: checkImg
        source: toggleArea.isChecked ? "./assets/img/checked.svg" : "./assets/img/unchecked.svg"
        anchors{
            verticalCenter: parent.verticalCenter
        }
    }

    Text{
        id: textInput
        text: parent.nameOption
        anchors{
            left: checkImg.right
            leftMargin: 4
            verticalCenter: checkImg.verticalCenter
        }
        font.pixelSize: checkImg.height*2/3
    }

    MouseArea{
        id: toggleArea
        property bool isChecked: false
        anchors.fill: checkImg
        onClicked: {
            isChecked = !isChecked
            checked(isChecked)
        }
    }

}
