#include "randomtimer.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    srand( QDateTime::currentMSecsSinceEpoch() );

    qmlRegisterType<RandomTimer>("CustomComponent", 1,0,"RandomTimer");

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("ex-timer-export", "Main");

    return app.exec();
}
