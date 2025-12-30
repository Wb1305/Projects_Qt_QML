#include "client.h"

Client::Client(QObject *parent)
    : QObject{parent}
{
    connect(&_socket, &QTcpSocket::connected, this, &Client::onConnected);
    connect(&_socket, &QTcpSocket::errorOccurred, this, &Client::onErrorOccurred);
    connect(&_socket, &QTcpSocket::readyRead, this, &Client::onReadyRead);
}

void Client::conenctToServer(const QString &ip, const QString &port)
{
    _socket.connectToHost(ip, port.toUInt());

}

void Client::onConnected(){

    qInfo() << "Connected to host";

}

void Client::onErrorOccurred(QAbstractSocket::SocketError error){

    qInfo() << "Error" << error;

}

void Client::onReadyRead(){

    const auto message = _socket.readAll();
    emit newMessage(message);
}

void Client::sendMessage(const QString &message){

    _socket.write(message.toUtf8());
    _socket.flush();

}
