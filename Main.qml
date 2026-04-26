import QtQuick
import QtQuick.Controls

Window {
    id: window
    width: 400
    height: 600
    visible: true
    title: "Flappy Bird - Hassan Edition"
    color: "#70c5ce"

    property int score: 0
    property bool gameRunning: false

    function terminateGame() {
        gameRunning = false;
        bird.y = window.height - bird.height;
    }

    // 1. العصفور
    Image {
        id: bird
        width: 70; height: 55
        x: 50; y: parent.height / 2
        z: 2
        // تأكد أن الاسم يطابق المكتوب في الـ CMake تماماً
        source: "image/Flappy Bird Sprite PNG.png"
        fillMode: Image.PreserveAspectFit

        NumberAnimation on y {
            id: birdAnim
            duration: 100
            easing.type: Easing.OutQuad
        }
    }

    // محرك اللعبة
    Timer {
        interval: 50; running: gameRunning; repeat: true
        onTriggered: {
            if (bird.y < window.height - bird.height) {
                bird.y += 10;
            } else {
                terminateGame();
            }

            if (pipeSystem.x < (bird.x + bird.width) && (pipeSystem.x + 60) > bird.x) {
                if (bird.y < pipeSystem.gapStart || (bird.y + bird.height) > (pipeSystem.gapStart + 140)) {
                    terminateGame();
                }
            }
        }
    }

    // 2. نظام الأعمدة
    Item {
        id: pipeSystem
        property int gapStart: Math.random() * (window.height - 250) + 50
        x: window.width

        // العمود العلوي
        Image {
                    id: topPipe
                    width: 60; height: pipeSystem.gapStart
                    source: "image/Flappy Bird Character Flying.png"
                    // استخدم PreserveAspectCrop إذا كانت الصورة طويلة جداً وتريدها أن تُقص لتملأ العرض
                    fillMode: Image.TileVertically
                    anchors.bottom: gap.top; anchors.left: gap.left
                    rotation: 180 // لقلب الـ Pipe العلوي
                }

                Item { id: gap; width: 60; height: 140; y: pipeSystem.gapStart; x: 0 }

                // العمود السفلي
                Image {
                    id: bottomPipe
                    width: 60; height: window.height - (pipeSystem.gapStart + 140)
                    source: "image/Flappy Bird Character Flying.png"
                    fillMode: Image.TileVertically
                    anchors.top: gap.bottom; anchors.left: gap.left
                }

        SequentialAnimation {
            id: pipeAnimation
            running: gameRunning
            loops: Animation.Infinite
            NumberAnimation { target: pipeSystem; property: "x"; from: window.width; to: -100; duration: 2500 }
            PropertyAction { target: pipeSystem; property: "gapStart"; value: Math.random() * (window.height - 250) + 50 }
            ScriptAction { script: { score++; } }
        }
    }

    // 3. التحكم
    Item {
        focus: true
        Keys.onSpacePressed: {
            if (!gameRunning) {
                bird.y = window.height / 2;
                pipeSystem.x = window.width;
                score = 0;
                gameRunning = true;
            }

            birdAnim.stop();
            birdAnim.to = bird.y - 70;
            if (birdAnim.to < 0) birdAnim.to = 0;
            birdAnim.start();
        }
    }

    Text {
        text: gameRunning ? "Score: " + score : "GAME OVER\nPress SPACE to Restart"
        horizontalAlignment: Text.AlignHCenter
        anchors.horizontalCenter: parent.horizontalCenter
        z: 3
        y: 50; font.pixelSize: 30; font.bold: true; color: "white"
        style: Text.Outline; styleColor: "black"
    }
}