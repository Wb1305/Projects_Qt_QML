#include "myclass.h"
#include<QDebug>

MyClass::MyClass(QObject *parent)
    : QObject{parent}, m_colorVal("yellow")
{

    // m_colorVal = "yellow";
}

// MyClass::MyClass()
// {

// }

void MyClass::setColorVal(const QString &colorVal)
{
    if(colorVal == m_colorVal) return;
    qDebug()<<"Set color = "<<colorVal;
    m_colorVal = colorVal;
    emit colorValChanged();
}

QString MyClass::getColorVal() const
{
    return m_colorVal;
}
