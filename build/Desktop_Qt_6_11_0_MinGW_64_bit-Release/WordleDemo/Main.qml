import QtQuick
import QtQuick.Controls

Window {
    width: 700
    height: 900
    visible: true
    color: "black"
    title: qsTr("Wordle Demo")
    visibility: Window.Maximized

    property int currentIndex: 0
    property int currentRow: 0
    property int endgame: 0
    property var letters: Array(30).fill("")
    property var letterStates: Array(30).fill(-1)
    property var keyStates: {
        "Q":-1,"W":-1,"E":-1,"R":-1,"T":-1,"Y":-1,"U":-1,"I":-1,"O":-1,"P":-1,
        "A":-1,"S":-1,"D":-1,"F":-1,"G":-1,"H":-1,"J":-1,"K":-1,"L":-1,
        "Z":-1,"X":-1,"C":-1,"V":-1,"B":-1,"N":-1,"M":-1
    }

    //RESETING EVERYTHING ON EVERY RESTART
    function resetGame() {
        letters = Array(30).fill("")
        letterStates = Array(30).fill(-1)
        currentIndex = 0
        currentRow = 0
        endgame = 0
        letterChecker.reset()
        keyStates = {
            "Q":-1,"W":-1,"E":-1,"R":-1,"T":-1,"Y":-1,"U":-1,"I":-1,"O":-1,"P":-1,
            "A":-1,"S":-1,"D":-1,"F":-1,"G":-1,"H":-1,"J":-1,"K":-1,"L":-1,
            "Z":-1,"X":-1,"C":-1,"V":-1,"B":-1,"N":-1,"M":-1
        }

    }

    //TO QUICKLY CLOSE INVALID WORD POPUP, USING ENTER KEY TO CLOSE
    Shortcut {
        sequences: ["Return", "Enter"]
        context: Qt.ApplicationShortcut
        enabled: invalidWordDialog.visible
        onActivated: invalidWordDialog.close()
    }

    //INVALID WORD POPUP
    Popup {
        id: invalidWordDialog
        anchors.centerIn: parent
        modal: true
        closePolicy: Popup.NoAutoClose

        background: Rectangle {
            color: "#1a1a1a"
            radius: 10
        }

        Column {
            spacing: 20
            anchors.centerIn: parent

            Text {
                text: "Invalid word. Please try again."
                color: "white"
                font.pixelSize: 12
            }

            Row {
                spacing: 8
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    width: 50
                    height: 40
                    color: "grey"
                    radius: 8

                    Text {
                        text: "Ok"
                        color: "white"
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            invalidWordDialog.close()
                        }
                    }
                }
            }
        }
    }

    //GAME WON POPUP
    Popup {
        id: gameWon
        anchors.centerIn: parent
        modal: true
        closePolicy: Popup.NoAutoClose

        background: Rectangle {
            color: "#1a1a1a"
            radius: 10
        }

        Timer {
            id: winTimer
            interval: 1500
            onTriggered: gameWon.open()
        }

        Column {
            spacing: 20
            anchors.centerIn: parent

            Text {
                text: "You Won!"
                color: "white"
                font.pixelSize: 12
            }
            Text {
                text: "Congrulations!! You won the game. Do you want to end it or reset it?"
                color: "white"
                font.pixelSize: 12
            }

            Row {
                spacing: 10
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    width: 100
                    height: 40
                    color: "green"
                    radius: 8

                    Text {
                        text: "Restart"
                        color: "white"
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            resetGame()
                            gameWon.close()
                        }
                    }
                }

                Rectangle {
                    width: 100
                    height: 40
                    color: "#333"
                    radius: 8

                    Text {
                        text: "Quit"
                        color: "white"
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Qt.quit()
                    }
                }
            }
        }
    }

    //GAME LOSE POPUP
    Popup {
        id: gameLose
        anchors.centerIn: parent
        modal: true
        closePolicy: Popup.NoAutoClose

        background: Rectangle {
            radius: 10
            color: "#1a1a1a"
        }

        Timer {
            id: loseTimer
            interval: 1500
            onTriggered: gameLose.open()
        }

        onOpened: {
            correctWordText.text = "The correct word was: " + letterChecker.gettertargetWord()
        }

        Column {
            spacing: 20
            anchors.centerIn: parent

            Text {
                text: "You Lose :("
                color: "white"
                font.pixelSize: 12
            }
            Text {
                id: correctWordText
                color: "white"
                font.pixelSize: 12
            }
            Text {
                text: "Do you want to try it again or end the game?"
                color: "white"
                font.pixelSize: 12
            }

            Row {
                spacing: 10
                anchors.horizontalCenter: parent.horizontalCenter

                Rectangle {
                    width: 100
                    height: 40
                    color: "green"
                    radius: 8

                    Text {
                        text: "Restart"
                        color: "white"
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: {
                            resetGame()
                            gameLose.close()
                        }
                    }
                }

                Rectangle {
                    width: 100
                    height: 40
                    color: "#333"
                    radius: 8

                    Text {
                        text: "Quit"
                        color: "white"
                        anchors.centerIn: parent
                    }

                    MouseArea {
                        anchors.fill: parent
                        onClicked: Qt.quit()
                    }
                }
            }
        }
    }

    //WORD INPUT ZONE
    Column {
        anchors.centerIn: parent
        spacing: 20

        Text {
            anchors.horizontalCenter: parent.horizontalCenter
            text: "WORDLE"
            color: "white"
            font.pixelSize: 48
            font.bold: true
        }

        Grid {
            columns: 5
            rows: 6
            spacing: 8
            anchors.horizontalCenter: parent.horizontalCenter

            Repeater {
                id: gridLetters
                model: 30

                Rectangle {
                    id: recLetters
                    SequentialAnimation {
                        id: popAnimation

                        NumberAnimation{
                            target: recLetters; property: "scale"; to: 1.12; duration: 80
                        }
                        NumberAnimation{
                            target: recLetters; property: "scale"; to: 1.0; duration: 80
                        }
                    }

                    function playAnimation() {
                        popAnimation.start()
                    }

                    width: 60
                    height: 60
                    property int myIndex: index
                    color: letterStates[index] === 0 ? "green" :
                            letterStates[index] === 1 ? "orange" :
                            letterStates[index] === -1 ? "black" : "gray"
                    border.color: "gray"
                    border.width: 2

                    Text {
                        text: letters[index]
                        color: "white"
                        anchors.centerIn: parent
                        font.pixelSize: 24
                        font.bold: true
                    }

                    Behavior on color {
                        ColorAnimation {
                            duration: 500
                        }
                    }
                }
            }
        }

        //KEYBOARD ZONE
        Column {
            spacing: 8
            anchors.horizontalCenter: parent.horizontalCenter

            Row {
                spacing: 8

                Repeater {
                    model: ["Q","W","E","R","T","Y","U","I","O","P"]


                    Rectangle {
                        width: 60
                        height: 60
                        color: keyStates[modelData] === 0 ? "green" :
                                keyStates[modelData] === 1 ? "orange" :
                                keyStates[modelData] === -1 ? "black" : "gray"
                        border.color: "gray"
                        border.width: 2

                        Text {
                            text: modelData
                            color: "white"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                            font.bold: true
                        }
                    }
                }
            }
            Row {
                spacing: 8
                x: 30

                Repeater {
                    model: ["A","S","D","F","G","H","J","K","L"]

                    Rectangle {
                        width: 60
                        height: 60
                        color: keyStates[modelData] === 0 ? "green" :
                                keyStates[modelData] === 1 ? "orange" :
                                keyStates[modelData] === -1 ? "black" : "gray"
                        border.color: "gray"
                        border.width: 2

                        Text {
                            text: modelData
                            color: "white"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                            font.bold: true
                        }
                    }
                }
            }
            Row {
                spacing: 8

                Rectangle {
                    width: 100
                    height: 60
                    radius: 8
                    color: "black"
                    border.color: "gray"
                    border.width: 2
                    Text {
                        anchors.centerIn: parent
                        color: "white"
                        text: "ENTER"
                        font.pixelSize: 24
                        font.bold: true
                    }
                }

                Repeater {
                    model: ["Z","X","C","V","B","N","M"]

                    Rectangle {
                        width: 60
                        height: 60
                        color: keyStates[modelData] === 0 ? "green" :
                                keyStates[modelData] === 1 ? "orange" :
                                keyStates[modelData] === -1 ? "black" : "gray"
                        border.color: "gray"
                        border.width: 2

                        Text {
                            text: modelData
                            color: "white"
                            anchors.centerIn: parent
                            font.pixelSize: 24
                            font.bold: true
                        }
                    }
                }
                Rectangle {
                    width: 100
                    height: 60
                    radius: 8
                    color: "black"
                    border.color: "gray"
                    border.width: 2
                    Text {
                        anchors.centerIn: parent
                        color: "white"
                        text: "⌫"
                        font.pixelSize: 24
                        font.bold: true
                    }
                }
            }
        }
    }


    //CATCHING KEYBOARD ACTIONS
    Item {
        focus: true
        Keys.onPressed: function(event) {

            if (invalidWordDialog.visible && (event.key === Qt.Key_Return || event.key === Qt.Key_Enter)) {
                invalidWordDialog.close()
                event.accepted = true
                return
            }

            if (invalidWordDialog.visible || gameWon.visible || gameLose.visible) {
                event.accepted = true
                return
            }

            if (event.key >= Qt.Key_A && event.key <= Qt.Key_Z) {
                if (currentIndex < 30) {
                    if (currentIndex < currentRow * 5 + 5) {
                        var temp = letters.slice()
                        temp[currentIndex] = String.fromCharCode(event.key)
                        letters = temp
                        currentIndex++
                        gridLetters.itemAt(currentIndex - 1).playAnimation()
                    }
                }
            }

            //ENTER KEY
            if (event.key === Qt.Key_Return && currentIndex == currentRow * 5 + 5) {
                var guess = letters.slice(currentRow * 5, currentRow * 5 + 5).join("").toLowerCase()
                if (letterChecker.isValidWord(guess)) {
                    var result = letterChecker.checkWord(guess)
                    var temp2 = letterStates.slice()
                    for (var i = 0; i < 5; i++) {
                        temp2[currentRow * 5 + i ] = result[i]
                        var currentState = keyStates[guess[i]]
                        if (currentState !== 0){
                            var temp3 = Object.assign({}, keyStates)
                            temp3[guess[i].toUpperCase()] = result[i]
                        }
                        keyStates = temp3
                    }
                    letterStates = temp2
                    if (result.every(state => state === 0)) {
                        winTimer.start()
                    }
                    else if (currentRow === 5) {
                        loseTimer.start()
                        endgame = 1
                    }
                    currentRow++
                    currentIndex = currentRow * 5

                } else {
                    invalidWordDialog.open()
                }
            }
            //DELETE KEY
            if (event.key === Qt.Key_Backspace) {
                if (endgame === 0) {
                    if (currentIndex > 0 && (currentIndex > currentRow * 5 && currentIndex <= currentRow * 5 + 5)) {
                        currentIndex--
                        var temp1 = letters.slice()
                        temp1[currentIndex] = ""
                        letters = temp1
                    }
                }

            }
        }
    }
}
