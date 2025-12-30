#include "alluppercaseproxymodel.h"
#include "playlistmodel.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQmlContext>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;

    PlayListModel model;
    AllUpperCaseProxyModel proxyModel;
    proxyModel.setSourceModel(&model);

    engine.rootContext()->setContextProperty("_cppModel", &model);
    engine.rootContext()->setContextProperty("_cppProxyModel", &proxyModel);

    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("ex-qmlqidentityproxymodel", "Main");

    return app.exec();
}
