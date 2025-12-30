#include "myclass.h"
#include<QDebug>

MyClass::MyClass(QObject *parent)
    : QObject{parent}
{
    int m_val = 0;

}

void MyClass::setValue(int val)
{
    if(m_val == val) return;
    m_val = val;
    // qDebug()<<"Value is setted: " << m_val;
    emit signalValChanged(m_val);
}

void MyClass::slotHandleValChanged(int val)
{
    qDebug() <<"Value is setted: " << val;
}
