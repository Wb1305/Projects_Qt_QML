#ifndef CLIENT_H
#define CLIENT_H

#include <QObject>
#include <QTcpSocket>

class Client : public QObject
{
    Q_OBJECT
public:
    explicit Client(QObject *parent = nullptr);

signals:
    void newMessage(const QByteArray &ba);
public slots:
    void sendMessage(const QString &message);
    void conenctToServer(const QString &ip, const QString &port);

private slots:
    void onConnected();
    void onErrorOccurred(QAbstractSocket::SocketError error);
    void onReadyRead();

private :
    QTcpSocket _socket;

};

#endif // CLIENT_H
