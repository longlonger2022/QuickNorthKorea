import QtQuick
import QtQuick.Controls
import QtQuick.Layouts
import Qt.labs.platform

ApplicationWindow {
    id: mainWindow
    width: Screen.width / 4
    height: Screen.height / 2
    visible: true
    title: qsTr("一键恩情")
    font.family: "Maple Mono NF CN"

    SystemTrayIcon {
        id: tray
        visible: true
        icon.source: "qrc:/assets/images/icon.png"
        tooltip: qsTr("一键恩情 \o/")
        menu: Menu {
            MenuItem {
                text: qsTr("Stop Kim!")
                onTriggered: {
                    Qt.quit();
                }
            }
        }
    }

    Component {
        id: fullscreenWindowComponent

        FullscreenWindow {
            id: fullscreenWindow
        }
    }

    Loader {
        id: fullscreenWindowLoader
        active: false
    }

    ColumnLayout {
        id: culumnLayout
        spacing: 30
        anchors.centerIn: parent

        Text {
            id: disclaimerText1
            Layout.alignment: Qt.AlignCenter
            horizontalAlignment: Text.AlignHCenter
            text: qsTr("本软件仅用于娱乐，不代表制作者的任何立场。\n本软件制作者完全支持社会主义，坚持中国共产党的领导。")
            opacity: 0.5
        }

        Image {
            id: image
            Layout.alignment: Qt.AlignCenter
            Layout.preferredHeight: mainWindow.height / 2
            fillMode: Image.PreserveAspectFit
            source: "qrc:/assets/images/avatars/kim_jong-un.jpg"
        }

        TextMetrics {
            id: comboMetrics
            font: comboBox.font
            text: "Kim Jong-un"
        }

        ComboBox {
            id: comboBox
            Layout.alignment: Qt.AlignCenter
            Layout.preferredWidth: comboMetrics.width + comboBox.leftPadding + comboBox.rightPadding
            model: ["Kim Jong-un", "Kim Jong-il", "Kim Il-sung"]

            onCurrentTextChanged: {
                if (comboBox.currentText === "Kim Jong-un") {
                    image.source = "qrc:/assets/images/avatars/kim_jong-un.jpg";
                    text.text = qsTr("一键感受将军的恩情!");
                    startButton.enabled = true;
                }
                else if (comboBox.currentText === "Kim Jong-il") {
                    image.source = "qrc:/assets/images/avatars/kim_jong-il.jpg";
                    text.text = qsTr("该选项暂时缺少素材……");
                    startButton.enabled = false;
                }
                else {
                    image.source = "qrc:/assets/images/avatars/kim_il-sung.jpg";
                    text.text = qsTr("该选项暂时缺少素材……");
                    startButton.enabled = false;
                }
            }
        }

        Text {
            id: text
            Layout.alignment: Qt.AlignCenter
            text: qsTr("一键感受将军的恩情!")
        }

        Button {
            id: startButton
            Layout.alignment: Qt.AlignCenter
            text: qsTr("一键恩情!")

            onClicked: {
                var videoSource;
                if (comboBox.currentIndex === 0)
                    videoSource = "qrc:/assets/videos/kim_jong-un_speech.mp4";
                else if (comboBox.currentIndex === 1) // 其实下面的都没用
                    videoSource = "qrc:/assets/videos/kim_jong-il_speech.mp4";
                else
                    videoSource = "qrc:/assets/videos/kim_il-sung_speech.mp4";

                fullscreenWindowLoader.setSource("FullscreenWindow.qml", { "speechVideoSource": videoSource });
                fullscreenWindowLoader.active = true;
                startButton.enabled = false;
            }
        }
    }
}
