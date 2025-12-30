#ifndef DATABASE_H
#define DATABASE_H

#include <QObject>
#include <QHash>
#include "person.h"

class Database : public QObject
{
    Q_OBJECT
    // Q_PROPERTY()
public:
    explicit Database(QObject *parent = nullptr);

    Q_INVOKABLE Person lookup(const QString &name) const;
    Q_INVOKABLE Person makePerson(const QString &name, int age);
    Q_INVOKABLE void addPerson(const Person &person);
    Q_INVOKABLE void printPerson();

private:
    QHash<QString, Person> m_persons;

signals:
};

#endif // DATABASE_H
