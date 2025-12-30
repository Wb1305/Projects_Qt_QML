#ifndef TODOITEM_H
#define TODOITEM_H

#include <QString>

class TodoItem
{
public:
    explicit TodoItem(const QString &content, const bool &isDone = false){

        pContent = content;
        pIsDone = isDone;
    };

    QString content() const;
    bool isDone() const;
    bool setContent(const QString &content);
    bool setIsDone(const bool &isDone);

private:
    QString pContent;
    bool pIsDone = false;
};

#endif // TODOITEM_H
