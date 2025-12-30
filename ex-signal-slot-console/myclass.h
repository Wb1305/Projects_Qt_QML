#ifndef MYCLASS_H
#define MYCLASS_H

#include <QObject>

class myClass : public QObject
{
    Q_OBJECT
public:
    explicit myClass(QObject *parent = nullptr);

signals:
    void signal_1();
    void signal_2();
    void signal_3(int a, int b);
    void signal_4(int a);

public slots:
    void printName(QString name);
    void slot_1();
    void slot_2();
    void slot_3(int a, int b);
    void slot_4(int a);
};

#endif // MYCLASS_H
