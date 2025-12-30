#ifndef BACKEND_H
#define BACKEND_H

#include <QObject>
#include <QSize>
#include <QDateTime>

class Backend : public QObject
{
    Q_OBJECT
    Q_PROPERTY(QString aString READ aString CONSTANT)
    Q_PROPERTY(QSize aSize READ aSize CONSTANT)
    Q_PROPERTY(QDateTime today READ today CONSTANT)

public:
    explicit Backend(QObject *parent = nullptr) : QObject(parent) {}

    QString aString() const { return "NMP"; }
    QSize aSize() const { return QSize(400, 400); }
    QDateTime today() const { return QDateTime::currentDateTime(); }
};

#endif // BACKEND_H
