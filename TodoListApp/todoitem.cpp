#include "todoitem.h"

// TodoItem::TodoItem() {}

QString TodoItem::content() const
{
    return pContent;
}

bool TodoItem::isDone() const
{
    return pIsDone;
}

bool TodoItem::setContent(const QString &content)
{
    if(content == pContent)
        return false;
    pContent = content;
    return true;
}

bool TodoItem::setIsDone(const bool &isDone)
{
    if(isDone == pIsDone)
        return false;
    pIsDone = isDone;
    return true;
}
