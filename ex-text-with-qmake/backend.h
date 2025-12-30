#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>

class Backend : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString status READ status WRITE setStatus NOTIFY statusChanged )
public:
    explicit Backend(QObject *parent = nullptr);

    Q_INVOKABLE void login(QString &userName, QString &passWord);
    QString status() const;
    void setStatus(QString const &status);

signals:
    void loginSuccess();
    void loginFail();
    void statusChanged();
private:
    QString mUserName;
    QString mPassword;
    QString mStatus;

};

#endif // BACKEND_H
