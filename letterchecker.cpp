#include "letterchecker.h"
#include <QStringList>
#include <QFile>
#include <QTextStream>
#include <QDebug>
#include <QRandomGenerator>

//OPENING WORDS.TXT FILE
LetterChecker::LetterChecker(QObject *parent) : QObject(parent) {
    QFile file;
    const QStringList resourcePaths = {
        QStringLiteral(":/words.txt"),
        QStringLiteral(":/qt/qml/WordleDemo/words.txt"),
        QStringLiteral(":/WordleDemo/words.txt")
    };

    bool opened = false;
    for (const QString &path : resourcePaths) {
        file.setFileName(path);
        if (file.open(QIODevice::ReadOnly)) {
            opened = true;
            break;
        }
    }

    if (opened) {
        QTextStream in(&file);
        while (!in.atEnd()) {
            QString word = in.readLine().toLower().trimmed();
            wordList.append(word);
        }
        file.close();
    }
    reset();
}

//GETTER METHOD FOR TARGET WORD
QString LetterChecker::gettertargetWord() {
    return targetWord.toUpper();
}

//CHECKING IF THE USER INPUT EXISTS IN THE WORDS.TXT FILE
bool LetterChecker::isValidWord(QString word) {
    return wordList.contains(word);
}

//CHANGING TARGET WORD EVERY RESTART
void LetterChecker::reset() {
    int randomIndex = QRandomGenerator::global()->bounded(wordList.size());
    targetWord = wordList[randomIndex];
    qDebug() << "Target Word is: " << targetWord;
}

//COMPARING TARGET WORD AND USER INPUT, COLORING THE BOXES
QVector<LetterChecker::LetterState> LetterChecker::checkWord(QString guess) {
    QVector<LetterState> result(5, Wrong);
    QMap<QChar, int> charCount;

    for (QChar c : targetWord) {
        charCount[c]++;
    }

    for (int i = 0; i < 5; i++) {
        if (guess[i] == targetWord[i]) {
            result[i] = Correct;
            charCount[guess[i]]--;
        }
        else if (result[i] != Correct && charCount[guess[i]] > 0) {
            result[i] = Misplaced;
            charCount[guess[i]]--;
        } else {
            result[i] = Wrong;
        }
    }
    return result;
}