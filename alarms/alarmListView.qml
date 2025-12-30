import QtQuick

ListView {
    id: alarmListView
    anchors.fill: parent
    model: AlarmModel {}
    delegate: AlarmDelegate {}

}
