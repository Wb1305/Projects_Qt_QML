#include "server.h"

Server::Server(QObject *parent)
    : QObject{parent}
{

    connect(&_server, &::QTcpServer::newConnection, this, &Server::onNewConnection);
    connect(this, &Server::newMessage, this, &Server::onNewMessage);
    if(_server.listen(QHostAddress::Any, 8080)){
        qInfo() << "Listening...";
    }
}

void Server::onNewConnection()
{
    const auto client = _server.nextPendingConnection();
    if(client==nullptr) {
        return;
    }

    qInfo() << "New Client Connected";
    _clients.insert(this->getClientKey(client), client);
    connect(client, &QTcpSocket::readyRead,this, &Server::onReadyRead);
    connect(client, &QTcpSocket::disconnected, this, &Server::onDisconnected);

}

void Server::onReadyRead()
{
    const auto client = qobject_cast<QTcpSocket*>(sender());
    if(client==nullptr) {
        return;
    }

    const auto message = this -> getClientKey(client).toUtf8() + ": " + client->readAll();
    emit newMessage(message);


}
void Server::onDisconnected(){
    const auto client = qobject_cast<QTcpSocket*>(sender());
    if(client==nullptr) {
        return;
    }

    _clients.remove(this->getClientKey(client));
}

QString Server::getClientKey(const QTcpSocket *client) const
{
    return client->peerAddress().toString().append(":").append(QString::number(client->peerPort()));
}
void Server::onNewMessage(const QByteArray &ba){
    for (const auto &client : std::as_const(_clients)) {
        client -> write(ba);
        client -> flush();
    }


}
void Server::sendMessage(const QString &message){
    emit newMessage(message.toUtf8());
}
// QString getClientKey(const QTcpSocket *client)  {

//     return client->peerAddress().toString().append(":").append(QString::number(client->peerPort()));
// }
