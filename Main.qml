import QtQuick
import QtQuick.Layouts
import QtQuick.Controls.Basic
import IOT_controller
import QtQuick.Controls

ApplicationWindow {
    id: window
    width: 640
    height: 480
    minimumWidth: 200
    minimumHeight: 250
    visible: true
    title: qsTr("Iot Controller")
    color: "navy"
    Light_Controll {
        id: homeLight
    }
    Temp_controller{
        id: homeTemp
    }

    Drawer {
        id: drawer
        width: 0.33 * window.width
        height: window.height
        dragMargin: width
        opacity: 0.7
    }
    SwipeView {
        id: mainViwe
        anchors.fill: parent
        anchors.margins:20
        currentIndex: 0
        Item {
            id: homeView
            GridLayout {
                id: grid
                // columns: width < 400 ? 1 : 2
                rowSpacing: 0
                columnSpacing: 0
                anchors.fill: parent
                columns: window.width/200
                LightCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    lightBritness: homeLight.britness
                    lightState: homeLight.lightState
                    name: qsTr("Home")
                    onLightBritnessChanged: function () {
                        homeLight.britness = lightBritness;
                    }
                    onLightStateChanged: function () {
                        homeLight.lightState = lightState;
                    }
                }
                TempCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    roomTemp: homeTemp.roomTemp
                    targetTemp: homeTemp.targetTemp
                    name: qsTr("Home")
                    onTargetTempChanged:homeTemp.targetTemp=targetTemp
                }
                TempCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    roomTemp: 20.42387874
                    targetTemp: 25.984398
                    name: qsTr("Home")
                }
                LightCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    lightBritness: homeLight.britness
                    lightState: homeLight.lightState
                    name: qsTr("Home")
                    onLightBritnessChanged: function () {
                        homeLight.britness = lightBritness;
                    }
                    onLightStateChanged: function () {
                        homeLight.lightState = lightState;
                    }
                }
                LightCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    lightBritness: homeLight.britness
                    lightState: homeLight.lightState
                    name: qsTr("Home")
                    onLightBritnessChanged: function () {
                        homeLight.britness = lightBritness;
                    }
                    onLightStateChanged: function () {
                        homeLight.lightState = lightState;
                    }
                }
                LightCard {
                    // Layout.margins:10
                    Layout.preferredWidth: parent.width * 0.25
                    Layout.preferredHeight: parent.width * 0.25
                    lightBritness: homeLight.britness
                    lightState: homeLight.lightState
                    name: qsTr("Home")
                    onLightBritnessChanged: function () {
                        homeLight.britness = lightBritness;
                    }
                    onLightStateChanged: function () {
                        homeLight.lightState = lightState;
                    }
                }
            }
        }
        Item {
            id: settingsView
        }
    }

    PageIndicator {
        id: indicator

        count: mainViwe.count
        currentIndex: mainViwe.currentIndex

        anchors.bottom: mainViwe.bottom
        anchors.horizontalCenter: parent.horizontalCenter
    }
}
