import QtQuick

// Window {
//     width: 400
//     height: 400
//     visible: true
//     title: qsTr("Hello World")

    Item {
        width: outputText.width + 20
        height: outputText.height + 20

        Text {
            id: outputText
            anchors.centerIn: parent
            text: "Press Me!"
            MouseArea {
                anchors.fill: parent
                onClicked: {
                    // // Accessing a global gadget
                    // console.log("Global lookup: ", _santa);

                    // // Returning a gadget from C++
                    // var santa = _db.lookup("Fake Santa")
                    // console.log("Looking Fake Santa up in the db: ", santa)

                    // // Returning a gadget back to C++
                    // _db.addPerson(_db.makePerson("Jesper", 18))
                    // var jesper = _db.lookup("Jesper")
                    // console.log("Adding Jesper to the DB and looking him up: ", jesper)

                    // // Updating a gadget
                    // jesper.age = 44
                    // console.log("Updating the gadget on the QML side: ", jesper)

                    // // Only the value on the QML side has been updated, the object in C++ remains unchanged
                    // jesper = _db.lookup("Jesper")
                    // console.log("Still the DB is unchanged: ", jesper)
                    // Accessing a global gadget
                    var message = "Global lookup: " + _santa + "\n"

                    // Returning a gadget from C++
                    var santa = _db.lookup("Fake Santa")
                    message += "Looking Fake Santa up in the db: " + santa.toString() + "\n"

                    // Returning a gadget back to C++
                    _db.addPerson(_db.makePerson("Jesper", 18))
                    // _db.addPerson(Person("Adam", 100))
                    var jesper = _db.lookup("Jesper")
                    message += "Adding Jesper to the DB and looking him up: " + jesper.toString() + "\n"

                    // Updating a gadget
                    jesper.age = 44
                    message += "Updating the gadget on the QML side: " + jesper.toString() + "\n"

                    // Only the value on the QML side has been updated, the object in C++ remains unchanged
                    jesper = _db.lookup("Jesper")
                    message += "Still the DB is unchanged: " + jesper.toString() + "\n"

                    // adam = _db.lookup("Adam")
                    // message += "Looking Adam: " + adam.toString() + "\n"

                    // Set the text to the outputText element
                    outputText.text = message
                    _db.printPerson()
                }
            }
        }
    }
// }
