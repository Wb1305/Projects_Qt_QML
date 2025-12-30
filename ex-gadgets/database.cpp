#include "database.h"
#include <QDebug>

Database::Database(QObject *parent)
    : QObject{parent}
{
    addPerson(Person("Fake Santa", 65));
}

Person Database::lookup(const QString &name) const
{
    return m_persons.value(name, Person("Unknown", -1));
}





void Database::printPerson()
{
    qDebug() << "Danh sach tat ca person:";
    for(auto item = m_persons.constBegin(); item != m_persons.constEnd(); ++item){
        QString key = item.key();
        Person value = item.value();
        qDebug()<<"Key: "<<key<<", Name: "<<value.name()<<", Age: "<<value.age();
    };
}

