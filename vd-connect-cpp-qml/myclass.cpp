#include <QDebug>
#include "myclass.h"

MyClass::MyClass(QObject *parent) : QObject(parent), m_name("Default Name") {}

QString MyClass::name() const {
    return m_name;
}



void MyClass::showMessage() {
    qDebug() << "Hello from C++! Name is:" << m_name;
}
