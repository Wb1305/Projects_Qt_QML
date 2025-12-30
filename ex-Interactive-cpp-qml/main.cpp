#include "myclass.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>
#include <QUrl>
#include <QQuickView>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    // qmlRegisterType<MyClass>("nmp.Myclass", 1, 0, "MyClass");

    MyClass myColor;
    engine.rootContext()->setContextProperty("myClass", &myColor);
    // engine.rootContext()->setContextProperty("MyClass", &myColor);

    // engine.load(QUrl(QStringLiteral("./Main.qml")));
    engine.load(QUrl(QStringLiteral("./ex-Interactive-cpp-qml/Main.qml")));
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("ex-Interactive-cpp-qml", "Main");

    return app.exec();
}
