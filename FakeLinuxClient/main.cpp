#include "linuxclientsender.h"
#include <QGuiApplication>
#include <QQmlApplicationEngine>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    LinuxClientSender sender;
    QString serverIp = "192.168.0.2";  // IP của Windows
    quint16 port = 8000;
    sender.start(serverIp,port, 2000);

    // QQmlApplicationEngine engine;
    // QObject::connect(
    //     &engine,
    //     &QQmlApplicationEngine::objectCreationFailed,
    //     &app,
    //     []() { QCoreApplication::exit(-1); },
    //     Qt::QueuedConnection);
    // engine.loadFromModule("FakeLinuxClient", "Main");

    return app.exec();
}
