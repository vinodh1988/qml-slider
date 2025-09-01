import QtQuick 2.15
import QtQuick.Controls 2.15
import QtQuick.Layouts 1.15
import QtQuick.Shapes 1.15

ApplicationWindow {
    visible: true
    width: 1200
    height: 600
    title: "Dialysis Machine UI Simulation"

    Rectangle {
        anchors.fill: parent
        color: "#f2f6fa"

        // Central Tube graphic
        Shape {
            anchors.centerIn: parent
            width: parent.width * 0.6
            height: parent.height * 0.4

            ShapePath {
                strokeWidth: 8
                strokeColor: "#999"
                fillColor: "transparent"

                startX: 50; startY: height/2
                PathLine { x: width/2 - 30; y: height/2 }
                PathArc { x: width/2 + 30; y: height/2; radiusX: 30; radiusY: 40 }
                PathLine { x: width - 50; y: height/2 }
            }
        }

        // Timer in the center
        Label {
            text: "0:00"
            font.pixelSize: 60
            anchors.centerIn: parent
            color: "black"
        }

        // Venous side gauge
        Rectangle {
            width: 200; height: 120
            color: "#eaf3ff"
            radius: 12
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.verticalCenter: parent.verticalCenter

            Column {
                anchors.centerIn: parent
                spacing: 6

                Label { text: "Venous"; font.pixelSize: 20; color: "blue" }

                Slider {
                    id: venousGauge
                    width: 160
                    from: -100; to: 300
                    value: 0
                }

                Label {
                    text: Math.round(venousGauge.value) + " mmHg"
                    font.pixelSize: 18
                }
            }
        }

        // Arterial side gauge
        Rectangle {
            width: 200; height: 120
            color: "#eaf3ff"
            radius: 12
            anchors.right: parent.right
            anchors.rightMargin: 40
            anchors.verticalCenter: parent.verticalCenter

            Column {
                anchors.centerIn: parent
                spacing: 6

                Label { text: "Arterial"; font.pixelSize: 20; color: "green" }

                Slider {
                    id: arterialGauge
                    width: 160
                    from: -250; to: 100
                    value: -1
                }

                Label {
                    text: Math.round(arterialGauge.value) + " mmHg"
                    font.pixelSize: 18
                }
            }
        }

        // BPM + Blood Pressure Display (Bottom Left)
        Rectangle {
            width: 200; height: 100
            color: "#ffffff"
            border.color: "#ccc"
            radius: 10
            anchors.left: parent.left
            anchors.leftMargin: 40
            anchors.bottom: parent.bottom
            anchors.bottomMargin: 40

            Column {
                anchors.centerIn: parent
                spacing: 8

                Label { text: "BPM"; font.pixelSize: 22; color: "#007acc" }
                Label { text: "141/73 mmHg"; font.pixelSize: 20; color: "black" }
                Label { text: "❤ 76"; font.pixelSize: 18; color: "red" }
            }
        }
    }
}
