#include "backend.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QString>
#include <QDateTime>
#include <QSize>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    QQmlContext* context = engine.rootContext();
    // context->setContextProperty("_aString", QString("NMP"));
    // context->setContextProperty("_aSize", QSize(400,400));
    // context->setContextProperty("_aDateTime", QDateTime::currentDateTime());

    Backend backend;
    context->setContextProperty("Backend", &backend);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("ex-simple-type-record", "Main");

    return app.exec();
}
