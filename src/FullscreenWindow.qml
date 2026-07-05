import QtQuick
import QtQuick.Controls
import QtMultimedia

ApplicationWindow {
    id: fullscreenWindow
    visible: true
    visibility: Window.FullScreen
    width: Screen.width
    height: Screen.height
    flags: Qt.WindowStaysOnTopHint | Qt.FramelessWindowHint
    title: qsTr("\o/")
    color: "transparent"
    font.family: "Maple Mono NF CN"

    property string speechVideoSource: "qrc:/assets/videos/kim_jong-un_speech.mp4"

    AudioOutput {
        id: musicOutput
        volume: 1.0
    }

    MediaPlayer {
        id: musicPlayer
        source: "qrc:/assets/audio/music.mp3"
        loops: MediaPlayer.Infinite
        audioOutput: musicOutput
    }

    Rectangle {
        id: flagRectangle
        x: 0
        y: 0
        width: 0
        height: fullscreenWindow.height
        color: "transparent"
        clip: true

        Image {
            id: flagImage
            x: 0
            y: 0
            width: fullscreenWindow.width
            height: fullscreenWindow.height
            source: "qrc:/assets/images/north_korea.png"
        }
    }

    Rectangle {
        id: videoRectangle
        x: 0
        y: 0
        width: 0
        height: fullscreenWindow.height
        color: "transparent"
        clip: true

        Video {
            id: speechVideo
            x: 0
            y: 0
            width: fullscreenWindow.width
            height: fullscreenWindow.height
            source: fullscreenWindow.speechVideoSource
            autoPlay: false
            endOfStreamPolicy: VideoOutput.KeepLastFrame
            fillMode: VideoOutput.PreserveAspectCrop
        }
    }

    Text {
        id: disclaimerText2
        text: qsTr("本软件仅用于娱乐，不代表制作者的任何立场。\n本软件制作者完全支持社会主义，坚持中国共产党的领导。")
        leftPadding: 25
        topPadding: 25
        font.pixelSize: 24
        color: "white"
        opacity: 0.5
    }

    SequentialAnimation {
        id: animation
        running: true

        PropertyAnimation {
            id: flagFirstShowAnimation
            target: flagRectangle
            property: "width"
            from: 0
            to: fullscreenWindow.width
            duration: 1000
            easing.type: Easing.InCubic
        }

        ScriptAction {
            script: {
                videoRectangle.visible = true;
                speechVideo.play();
            }
        }

        PropertyAnimation {
            id: videoShowAnimation
            target: videoRectangle
            property: "width"
            from: 0
            to: fullscreenWindow.width
            duration: 1000
            easing.type: Easing.OutCubic
        }

        PauseAnimation {
            duration: 6000
        }

        PropertyAnimation {
            id: hideAnimation
            target: fullscreenWindow
            property: "opacity"
            from: 1
            to: 0
            duration: 3000
            easing.type: Easing.InCubic
        }

        ScriptAction {
            script: {
                videoRectangle.visible = false;
                fullscreenWindow.flags = Qt.WindowStaysOnBottomHint | Qt.FramelessWindowHint
                fullscreenWindow.opacity = 1;
                musicPlayer.play();
            }
        }

        PropertyAnimation {
            id: flagSecondShowAnimation
            target: flagRectangle
            property: "height"
            from: 0
            to: fullscreenWindow.height
            duration: 2000
            easing.type: Easing.InOutExpo
        }
    }


}
