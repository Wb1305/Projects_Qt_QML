#ifndef LINUXCLIENTSENDER_H
#define LINUXCLIENTSENDER_H

#include <QObject>
#include <QTcpSocket>
#include <QTimer>

class LinuxClientSender : public QObject
{
    Q_OBJECT
public:
    explicit LinuxClientSender(QObject *parent = nullptr);

    void start(const QString& serverIp, quint16 port, int intervalMs = 2000);
signals:

private slots:
    void onConnected();
    void sendData();

private:
    QTcpSocket m_socket;
    QTimer m_timer;
};

#endif // LINUXCLIENTSENDER_H
