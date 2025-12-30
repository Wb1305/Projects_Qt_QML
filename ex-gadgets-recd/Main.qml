import QtQuick

Item{
    width: txt.width +20
    height: txt.height +20

    Text{
        id: txt
        anchors.centerIn: parent
        text: "Press me"

        MouseArea{
            anchors.fill: parent
            onClicked:{

                var msg = "Infor santa: " + _santa+"\n"
                var santa = _db.lookup("Fake Santa")
                msg += "Looking infor of Fake Santa in Db:" + santa + "\n"
                _db.addPerson(_db.makePerson("keyo", 20))

                var keyo = _db.lookup("keyo")
                msg+= "added Keyo and show infor: "+keyo+"\n"

                txt.text = msg

                _db.printPersons()

            }
        }
    }
}
