#include "database.h"
#include <qdebug.h>

Database::Database(QObject *parent)
    : QObject{parent}
{
    addPerson(Person("Fake Santa", 30));

}

Person Database::lookup(const QString &name) const
{
    return m_persons.value(name, Person("unKnown", 0));
}

Person Database::makePerson(const QString &name, int age)
{
    return Person(name, age);
}

void Database::addPerson(const Person &person)
{
    m_persons.insert(person.name(), person);
}

void Database::printPersons()
{
    qDebug()<<"Danh sach persons: ";

    for(auto item=m_persons.constBegin(); item!=m_persons.constEnd(); item++){
        QString key = item.key();
        Person value = item.value();
        qDebug()<<"Key: "<<key<<", Name: "<<value.name()<<", Age: "<<value.age();

    };
}


