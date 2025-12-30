import QtQuick 2.15
import QtQuick.Layouts 1.15
import QtQuick.Controls 2.15
import "../components"

Rectangle {
    color: Constants.bgSidebarLeft

    ColumnLayout {
        anchors.fill: parent
        anchors.margins: 20
        spacing: 8

        // Logo / Home indicator
        NavButton { text: "Home"; iconSource: "🏠"; isActive: true; Layout.bottomMargin: 20 }

        NavButton { text: "Your Library"; iconSource: "📚" }
        NavButton { text: "Bass Booster"; iconSource: "ılı" }

        Item { height: 20; Layout.fillWidth: true } // Spacer

        NavButton { text: "Create playlist"; iconSource: "⊕" }
        NavButton { text: "Liked Songs"; iconSource: "♡" }

        Item { Layout.fillHeight: true; Layout.fillWidth: true } // Đẩy Settings xuống đáy

        NavButton { text: "Settings"; iconSource: "⚙️" }
    }
}
