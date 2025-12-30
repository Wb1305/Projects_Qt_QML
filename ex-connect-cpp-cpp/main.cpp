#include <QCoreApplication>
#include "myclass.h"

int main(int argc, char *argv[])
{
    QCoreApplication a(argc, argv);
    MyClass myObj1, myObj2;

    QObject::connect(&myObj1, SIGNAL(signalValChanged(int)), &myObj2, SLOT(slotHandleValChanged(int)));
    myObj1.setValue(2);

    return a.exec();
}
