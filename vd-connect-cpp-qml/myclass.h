#ifndef MYCLASS_H
#define MYCLASS_H

#include <QObject>

class MyClass : public QObject {
    Q_OBJECT
    Q_PROPERTY(QString name READ name WRITE setName NOTIFY nameChanged)

public:
    explicit MyClass(QObject *parent = nullptr);

    QString name() const;
    void setName(const QString &name);

    Q_INVOKABLE void showMessage();
    // void showMessage();

signals:
    void nameChanged();

private:
    QString m_name;
};

#endif // MYCLASS_H
