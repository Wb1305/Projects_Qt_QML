#include "backend.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QQmlEngine>
#include <QQuickView>
#include <QDateTime>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    // QQuickView view;

    // view.setSource(QUrl::fromLocalFile("ex-simple-types/Main.qml"));
    // view.show();

    Backend backend;

    QQmlApplicationEngine engine;
    QQmlContext *context = engine.rootContext();
    context->setContextProperty("aString", QString("NMPpp"));
    context->setContextProperty("aSize", QSize(400, 420));
    context->setContextProperty("today", QDateTime::currentDateTime());

    // context->setContextProperty("backend", &backend);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);


    engine.loadFromModule("ex-simple-types", "Main");

    return app.exec();
}
