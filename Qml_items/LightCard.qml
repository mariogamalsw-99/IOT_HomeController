import QtQuick 2.15
import QtQuick.Layouts
import QtQuick.Controls
Item {
    id: rootItem
    required property real lightBritness
    required property bool lightState
    property string name
    Rectangle{
        z:-1
        color:"black"
        opacity:0.1
        anchors.fill:parent
        radius:10
    }

    Rectangle {
        id: card
        width: rootItem.width
        height: rootItem.height
        border.color: "white"
        border.width: 2
        radius:10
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
                Layout.preferredHeight:rootItem.height *0.2
                Layout.fillWidth:true
                Layout.topMargin: 10
                Layout.alignment: Qt.AlignCenter
                text:rootItem.name+" "+ qsTr("Britness")
                font.bold: true
                fontSizeMode:Text.HorizontalFit
                horizontalAlignment: Text.AlignHCenter
                verticalAlignment: Text.AlignVCenter
                color: "white"
            }
            RowLayout {
                Layout.preferredHeight: rootItem.height * 0.4
                Layout.alignment: Qt.AlignHCenter
                Rectangle {
                    Layout.preferredHeight: parent.height
                    Layout.preferredWidth: parent.height
                    Layout.alignment: Qt.AlignHCenter
                    radius: width / 2
                    gradient: Gradient {
                        GradientStop {
                            color: "black"
                            position: 1
                        }

                        GradientStop {
                            color: rootItem.lightState ? "white" : "black"
                            position: 1*(rootItem.lightBritness/80)-0.8
                        }
                    }
                }
             Switch{
                 // Layout.preferredHeight:rootItem.height/90
                 checked:rootItem.lightState
                 onToggled:rootItem.lightState=checked
             }

            }
            Slider{
                Layout.preferredHeight:rootItem.height * 0.2
                Layout.preferredWidth:rootItem.width*0.9
                from:0
                to:100
                value:rootItem.lightBritness
                onMoved:function()
                {
                                   rootItem.lightBritness=value
                }
            }
        }
    }
}
