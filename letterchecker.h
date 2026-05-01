#ifndef LETTERCHECKER_H
#define LETTERCHECKER_H
#include <QStringList>
#include <QString>
#include <QVector>
#include <QObject>
#include <QtQml>

class LetterChecker : public QObject {
    Q_OBJECT
    QML_ELEMENT

    private:
        QStringList wordList;
        QString targetWord;

    public:
        enum LetterState {
            Correct,
            Misplaced,
            Wrong
        };
        Q_ENUM(LetterState)

        explicit LetterChecker(QObject *parent = nullptr);
        Q_INVOKABLE QString gettertargetWord();
        Q_INVOKABLE bool isValidWord(QString word);
        Q_INVOKABLE QVector<LetterState> checkWord(QString guess);
        Q_INVOKABLE void reset();
};

#endif