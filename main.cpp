#include "letterchecker.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[]) {
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    LetterChecker checker;
    engine.rootContext()->setContextProperty("letterChecker", &checker);
    engine.loadFromModule("WordleDemo", "Main");

    return QCoreApplication::exec();
}