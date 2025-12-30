#include "stopwatch.h"
#include <qdebug.h>
#include <QTimer>

StopWatch::StopWatch(QObject *parent)
    : QObject{parent}
{
    mSecs = 0;
    QTimer *timer = new QTimer(this);
    connect(timer, &QTimer::timeout, this, &StopWatch::addOneSecs);
    timer->start(1000);

}

void StopWatch::addOneSecs()
{
    mSecs += 1;
    QString str = QString::asprintf("%d:%02d", mSecs/60, mSecs%60);
    qDebug()<<str;
}
