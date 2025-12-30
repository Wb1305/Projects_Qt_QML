#include "myclass.h"

MyClass::MyClass(QObject *parent)
    : QObject{parent}
{}

void MyClass::setName(const QString &name)
{
    if(name != mName){
        mName = name;
        emit changeName();
    }
}

QString MyClass::name() const
{
    return mName;
}


