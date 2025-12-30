#ifndef STOPWATCH_H
#define STOPWATCH_H

#include <QObject>

class StopWatch : public QObject
{
    Q_OBJECT
public:
    explicit StopWatch(QObject *parent = nullptr);

private:
    int mSecs;
signals:

private slots:
    void addOneSecs();
};

#endif // STOPWATCH_H
