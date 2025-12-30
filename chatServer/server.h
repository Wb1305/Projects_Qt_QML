#ifndef SERVER_H
#define SERVER_H

#include <QObject>
#include <QTcpServer>
#include <QTcpSocket>
#include <QHash>
class Server : public QObject
{
    Q_OBJECT
public:
    explicit Server(QObject *parent = nullptr);

signals:
    void newMessage(const QByteArray &message);
public slots:
    void sendMessage(const QString &message);

private slots:
    void onNewConnection();
    void onReadyRead();
    void onNewMessage(const QByteArray &ba);
    void onDisconnected();

private:
    QString getClientKey(const QTcpSocket *client) const;

private:
    QTcpServer _server;
    QHash<QString, QTcpSocket*> _clients;


};

#endif // SERVER_H
