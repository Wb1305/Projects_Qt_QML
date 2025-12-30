#include "user.h"
#include <qdebug.h>

User::User(QObject *parent)
    : QObject{parent}
{}

User::User(const QString &name, int age)
{
    m_name = name;
    m_age = age;
}

User::~User()
{
    qDebug()<<"User is destroy!";
}
