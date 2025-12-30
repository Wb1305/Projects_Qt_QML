#include "database.h"
#include "person.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickView>
#include <QQmlEngine>
#include<QQmlContext>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    // QObject::connect(
    //     &engine,
    //     &QQmlApplicationEngine::objectCreationFailed,
    //     &app,
    //     []() { QCoreApplication::exit(-1); },
    //     Qt::QueuedConnection);
    // engine.loadFromModule("ex-gadgets-recd", "Main");

    QQuickView view;
    qRegisterMetaType<Person>();

    view.engine()->rootContext()->setContextProperty("_santa", QVariant::fromValue(Person("Santa", 18)));
    Database db;
    view.engine()->rootContext()->setContextProperty("_db", &db);

    view.setSource(QUrl("ex-gadgets-recd/Main.qml"));
    view.show();

    return app.exec();
}
