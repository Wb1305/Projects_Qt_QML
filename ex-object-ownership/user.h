#ifndef USER_H
#define USER_H

#include <QObject>

class User : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString name MEMBER m_name)
    Q_PROPERTY(int age MEMBER m_age)
public:
    explicit User(QObject *parent = nullptr);
    User(const QString &name, int age);
    ~User();

private:
    QString m_name;
    int m_age;

signals:
};

#endif // USER_H
