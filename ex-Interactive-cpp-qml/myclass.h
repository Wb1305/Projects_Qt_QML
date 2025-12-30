#ifndef MYCLASS_H
#define MYCLASS_H

#include <QObject>

class MyClass : public QObject
{
    Q_OBJECT
    // Q_PROPERTY(QString getColorVal READ getColorVal WRITE setColorVal NOTIFY colorValChanged FINAL)
public:
    explicit MyClass(QObject *parent = nullptr);

    // MyClass();
    Q_INVOKABLE  void setColorVal(const QString &colorVal);
    Q_INVOKABLE  QString getColorVal() const;

private:
    QString m_colorVal;

signals:
    void colorValChanged();

public slots:

};

#endif // MYCLASS_H
