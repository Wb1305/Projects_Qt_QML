#include "backend.h"

Backend::Backend(QObject *parent)
    : QObject{parent}
{}

void Backend::login(QString &userName, QString &passWord)
{
    if(userName == "youtube" && passWord == "youtube"){
        emit loginSuccess();
    }else{
        setStatus("Username/Password is not correct");
        emit loginFail();
    }
}

QString Backend::status() const
{
    return mStatus;
}

void Backend::setStatus(const QString &status)
{
    if(mStatus == status){
        return;
    }
    mStatus = status;
    emit statusChanged();
}
