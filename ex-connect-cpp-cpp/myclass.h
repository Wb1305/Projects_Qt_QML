#ifndef MYCLASS_H
#define MYCLASS_H

#include <QObject>

class MyClass : public QObject
{
    Q_OBJECT
public:
    explicit MyClass(QObject *parent = nullptr);
    void setValue(int val);

signals:
    void signalValChanged(int val);

public slots:
    void slotHandleValChanged(int val);
private:
    int m_val;
};
#endif // MYCLASS_H
