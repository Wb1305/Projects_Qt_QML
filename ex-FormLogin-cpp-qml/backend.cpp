#include "backend.h"
#include <qdebug.h>

Backend::Backend(QObject *parent)
    : QObject{parent}
{
    mUserName = "username";
    mPassword = "password";
    mStatus = "Status";
}

void Backend::login(QString &userName, QString &passWord)
{
    if(userName != mUserName){
        emit loginFall();
        qDebug()<<"My username is not valid!";
    }
    if(passWord != mPassword){
        qDebug()<<"My passWord is not valid!";
        emit loginFall();
    }
    emit loginSucess();

}

QString Backend::status() const
{
    return mStatus;
}

void Backend::setStatus(const QString &status)
{
    if(status == mStatus){
        return;
    }
    mStatus = status;
    emit statusChanged();
}
