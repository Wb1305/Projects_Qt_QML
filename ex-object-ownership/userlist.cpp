#include "userlist.h"
#include <QQmlEngine>

UserList::UserList(QObject *parent)
    : QObject{parent}
{

    m_users<< new User("Jane", 18);
    m_users<< new User("Jonh", 20);
    m_users<< new User("Jazz", 18);
    m_users<< new User("Keyo", 18);
    m_users<< new User("Adam", 18);
}

UserList::~UserList()
{
    qDeleteAll(m_users);
}

int UserList::count() const
{
    return m_users.count();
}

QObject *UserList::userAt(int index) const
{
    if(index < 0 || index >= m_users.count()){

        return nullptr;
    }

    QQmlEngine::setObjectOwnership(m_users[index], QQmlEngine::CppOwnership);
    return m_users[index];
}
