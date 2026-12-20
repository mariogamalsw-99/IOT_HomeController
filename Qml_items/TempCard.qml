import QtQuick 2.15
import QtQuick.Layouts
import QtQuick.Controls

Item {
    id: rootItem
    required property real roomTemp
    required property real targetTemp
    property string name
    Rectangle {
        z: -1
        color: "black"
        opacity: 0.1
        anchors.fill: parent
        radius: 10
    }

    Rectangle {
        id: card
        width: rootItem.width
        height: rootItem.height
        border.color: "white"
        border.width: 2
        radius: 10
        gradient: Gradient {
            GradientStop {
                color: "white"
                position: -1
            }
            GradientStop {
                color: "transparent"
                position: 0.5
            }
            GradientStop {
                color: "black"
                position: 1.9
            }
        }
        ColumnLayout {
            anchors.horizontalCenter: parent.horizontalCenter
            // anchors.fill:parent
            // anchors.left:parent.left
            Text {
                Layout.preferredHeight: rootItem.height * 0.2
                Layout.fillWidth: true
                Layout.topMargin: 10
                Layout.alignment: Qt.AlignCenter
                text: rootItem.name + " " + qsTr("Tempreture")
                font.bold: true
                fontSizeMode: Text.HorizontalFit
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "white"
            }
            RowLayout {
                Layout.preferredHeight: rootItem.height * 0.2
                Layout.alignment: Qt.AlignTop
                Text {
                    Layout.preferredHeight: rootItem.height * 0.25
                    Layout.fillWidth: true
                    Layout.topMargin: 10
                    // Layout.alignment: Qt.AlignCenter
                    text: rootItem.roomTemp.toFixed(1) + "℃"
                    font.bold: true
                    fontSizeMode: Text.HorizontalFit
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignTop
                    color: {
                        let ratio = Math.max(0, Math.min(1,(rootItem.roomTemp - 16) / (35 - 16) ) )

                        // Cold: Blue (0, 100, 255)
                        // Hot:  Red  (255, 0, 0)

                        let r = 255 * ratio
                        let g = 100 * (1 - ratio)
                        let b = 255 * (1 - ratio)

                        return Qt.rgba(r / 255, g / 255, b / 255, 1)
                    }
                }
                Text {
                    Layout.preferredHeight: rootItem.height * 0.2
                    Layout.fillWidth: true
                    Layout.topMargin: 10
                    // Layout.alignment: Qt.AlignCenter
                    text:"->"
                    font.bold: true
                    fontSizeMode: Text.HorizontalFit
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignTop
                    color: "white"
                }
                Text {
                    Layout.preferredHeight: rootItem.height * 0.25
                    Layout.fillWidth: true
                    Layout.topMargin: 10
                    // Layout.alignment: Qt.AlignCenter
                    text: rootItem.targetTemp.toFixed(1) + "℃"
                    font.bold: true
                    fontSizeMode: Text.HorizontalFit
                    horizontalAlignment: Text.AlignHCenter
                    verticalAlignment: Text.AlignTop
                    color:  {
                        let ratio = Math.max(0, Math.min(1,(rootItem.targetTemp - 16) / (35 - 16) ) )

                        // Cold: Blue (0, 100, 255)
                        // Hot:  Red  (255, 0, 0)

                        let r = 255 * ratio
                        let g = 100 * (1 - ratio)
                        let b = 255 * (1 - ratio)

                        return Qt.rgba(r / 255, g / 255, b / 255, 1)
                    }
                }
            }
            Dial{
                Layout.preferredWidth:rootItem.width * 0.7
                Layout.preferredHeight:rootItem.height * 0.4
                from:16
                to:35
                value : rootItem.targetTemp
                stepSize:0.1
                snapMode:Dial.SnapOnRelease
                onMoved:function(){
                    rootItem.targetTemp=value;
                }
            }

            // Slider {
            //     Layout.preferredHeight: rootItem.height * 0.2
            //     Layout.preferredWidth: rootItem.width * 0.9
            //     from: 0
            //     to: 100
            //     value: rootItem.lightBritness
            //     onMoved: function () {
            //         rootItem.lightBritness = value;
            //     }
            // }
        }
    }
}
