#ifndef MYCLASS_H
#define MYCLASS_H

#include <QObject>

class MyClass : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString name READ name WRITE setName NOTIFY changeName)
public:
    explicit MyClass(QObject *parent = nullptr);

    Q_INVOKABLE void setName(const QString &name);
    QString name() const;

signals:
    void changeName();

private:
    QString mName;
};

#endif // MYCLASS_H
