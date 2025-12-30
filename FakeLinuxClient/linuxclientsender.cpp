#include "linuxclientsender.h"
#include <QJsonObject>
#include <QJsonDocument>
#include <QRandomGenerator>
#include <QDateTime>
#include <QDebug>

LinuxClientSender::LinuxClientSender(QObject *parent)
    : QObject{parent}
{
    connect(&m_socket, &QTcpSocket::connected, this, &LinuxClientSender::onConnected);
    connect(&m_timer, &QTimer::timeout, this, &LinuxClientSender::sendData);
}

void LinuxClientSender::start(const QString &serverIp, quint16 port, int intervalMs)
{
    qDebug() << "[LinuxClientSender] Connecting to" << serverIp << ":" << port;
    m_socket.connectToHost(serverIp, port);
    m_timer.setInterval(intervalMs);
}

void LinuxClientSender::onConnected()
{
    qDebug() << "[LinuxClientSender] Connected to server.";
    m_timer.start();
}

void LinuxClientSender::sendData()
{
    QJsonObject root;

    root["timestamp"] = QDateTime::currentDateTime().toString("yyyy-MM-dd hh:mm:ss");

    QJsonObject systemStats;

    // MEM
    QJsonObject mem;
    mem["RAM"] = 16000;
    mem["RAMPercent"] = QRandomGenerator::global()->bounded(20, 80);
    mem["SWAP"] = 2048;
    mem["SWAPPercent"] = QRandomGenerator::global()->bounded(0, 10);
    systemStats["MEM"] = mem;

    // coresCPU
    QJsonObject coresCPU;
    for (int i = 0; i < 8; ++i) {
        QJsonObject core;
        core["CPUUtilization"] = QRandomGenerator::global()->bounded(10, 90);
        core["CPUTemperature"] = 30 + QRandomGenerator::global()->bounded(0, 20);
        core["CPUFrequency"] = 3000;
        coresCPU[QString::number(i)] = core;
    }
    systemStats["coresCPU"] = coresCPU;

    // ProcessesStats
    QJsonObject procs;
    for (int pid : {123, 456}) {
        QJsonObject p;
        p["PID"] = pid;
        p["PName"] = (pid == 123) ? "chrome" : "vlc";
        p["PCPUUsagePercent"] = QRandomGenerator::global()->bounded(0, 25);
        p["PMEMUsageMB"] = QRandomGenerator::global()->bounded(500, 2000);
        p["PMEMUsagePercent"] = QRandomGenerator::global()->bounded(1, 20);
        procs[QString("<<%1>>").arg(pid)] = p;
    }
    root["SystemStats"] = systemStats;
    root["ProcessesStats"] = procs;

    QJsonDocument doc(root);
    QByteArray payload = doc.toJson(QJsonDocument::Compact);
    m_socket.write(payload);
    m_socket.flush();
}
