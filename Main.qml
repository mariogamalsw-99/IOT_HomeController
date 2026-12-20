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
    color:"navy"
    Light_Controll{
        id:homeLight
    }
    Drawer {
          id: drawer
          width: 0.33 * window.width
          height: window.height
          dragMargin:width
          opacity:0.7
      }
    SwipeView {
        id:mainViwe
        anchors.fill:parent
        currentIndex:0
        Item{
            id:homeView
            GridLayout {
                id: grid
                // columns: width < 400 ? 1 : 2
                rowSpacing: 0
                columnSpacing: 0
                anchors.fill: parent
                columns:window.width/100
                LightCard{
                    Layout.margins:10
                    Layout.preferredWidth:parent.width*0.25
                    Layout.preferredHeight:parent.width*0.25
                    lightBritness:homeLight.britness
                    lightState:homeLight.lightState
                    onLightBritnessChanged:function(){
                        homeLight.britness=lightBritness
                    }
                    onLightStateChanged:function(){
                        homeLight.lightState=lightState
                    }
                 }
            }

        }
        Item{
            id:settingsView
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
