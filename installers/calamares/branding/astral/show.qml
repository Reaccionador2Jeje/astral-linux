import QtQuick 2.0

Rectangle {
    width: 640
    height: 420
    color: "#111827"

    function onActivate() {}
    function onLeave() {}

    Text {
        anchors.centerIn: parent
        text: "ASTRAL Linux"
        color: "#f8fafc"
        font.pixelSize: 42
        font.bold: true
    }
}
