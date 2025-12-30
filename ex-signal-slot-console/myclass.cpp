#include "myclass.h"
#include<QDebug>

myClass::myClass(QObject *parent)
    : QObject{parent}
{}
void myClass::printName(QString name) {
    qDebug()<<"Name: "<<name;

}

void myClass::slot_1()
{
    qDebug() << "Signal 1 is called";
}

void myClass::slot_2()
{
    qDebug() << "Signal 2 is called";
}

void myClass::slot_3(int a, int b)
{
    qDebug() << "Signal 3 is called: a = " << a << ", b = "<<b;
}

void myClass::slot_4(int a)
{
    qDebug() << "Signal 4 is called : a = " << a;
};
