#ifndef USERLIST_H
#define USERLIST_H

#include "user.h"
#include <QObject>

class UserList : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int count READ count CONSTANT)
public:
    explicit UserList(QObject *parent = nullptr);
    ~UserList();
    int count() const;
    Q_INVOKABLE QObject* userAt(int index) const;

signals:

private:
    QVector<User*> m_users;
 };

#endif // USERLIST_H
