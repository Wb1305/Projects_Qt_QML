#include "myclass.h"
#include <QCoreApplication>

int main(int argc, char *argv[])
{
    QCoreApplication a(argc, argv);

    // myClass myObj;
    // myObj.printName("Phuong");
    myClass myObj1, myObj2;

    // QObject::connect(&myObj1, &myClass::signal_1, &myObj2, &myClass::slot_1);
    // QObject::connect(&myObj1, &myClass::signal_1, &myObj2, &myClass::slot_2);
    QObject::connect(&myObj1, &myClass::signal_3, &myObj1, &myClass::slot_3);
    // QObject::connect(&myObj1, SIGNAL(signal_3(int,int)), &myObj2, SLOT(slot_3(int,int)));
    // QObject::connect(&myObj1, SIGNAL(signal_3(int,int)), &myObj2, SLOT(slot_4(int)));

    // emit myObj1.signal_1();
    emit myObj1.signal_3(2,3);
    // emit myObj1.signal_3(4,5);

    return a.exec();
}
