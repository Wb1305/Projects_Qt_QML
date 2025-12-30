#include "database.h"
#include "person.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickView>
#include <QQmlContext>
#include <QQmlEngine>
#include <qqml.h>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // Person person;

    QQuickView view;
    // qRegisterMetaType<Person>();

    view.engine()->rootContext()->setContextProperty("_santa", QVariant::fromValue(Person("Santa", 256)));

    Database db;
    view.engine()->rootContext()->setContextProperty("_db", &db);

    view.setSource(QUrl("ex-gadgets/Main.qml"));
    view.show();

    // qRegisterMetaType<Person>();

    // Person person("Santa", 256);
    // QQmlContext *context = engine.rootContext();
    // context->setContextProperty("_santa", QVariant::fromValue(person));

    // Database db;
    // context->setContextProperty("_db", &db);


    // QObject::connect(
    //     &engine,
    //     &QQmlApplicationEngine::objectCreationFailed,
    //     &app,
    //     []() { QCoreApplication::exit(-1); },
    //     Qt::QueuedConnection);
    // engine.loadFromModule("ex-gadgets", "Main");

    return app.exec();
}
