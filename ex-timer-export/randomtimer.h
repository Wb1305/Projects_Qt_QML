#ifndef RANDOMTIMER_H
#define RANDOMTIMER_H

#include <QObject>
#include <QTimer>

class RandomTimer : public QObject
{
    Q_OBJECT
    Q_PROPERTY(int  interval READ interval WRITE setInterval NOTIFY intervalChanged)
    Q_PROPERTY(bool active READ isActive NOTIFY activeChanged)
public:
    explicit RandomTimer(QObject *parent = nullptr);
    void setInterval(int msec);
    int interval() const;
    bool isActive() const;
    Q_INVOKABLE int randomInterval(int min, int max) const;
signals:
    void timeout();
    void intervalChanged();
    void activeChanged();
public slots:
    void start();
    void stop();
private:
    QTimer* m_timer;

};

#endif // RANDOMTIMER_H
