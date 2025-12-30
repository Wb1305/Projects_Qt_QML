#include "todomodel.h"

// TodoModel::TodoModel() {}

TodoModel::TodoModel(QObject *parent):QAbstractListModel(parent){

    // pTodoList.append(TodoItem("hello mn", true));
    // pTodoList.append(TodoItem("xin chao mn", false));
    // pTodoList.append(TodoItem("hola mn", false));
}

int TodoModel::rowCount(const QModelIndex &parent) const
{
    return pTodoList.length();
}

QVariant TodoModel::data(const QModelIndex &index, int role) const
{
    if(!index.isValid()){
        return QVariant();
    }

    const TodoItem &item = pTodoList[index.row()];
    switch (role) {
    case ContentRole:
        return item.content();
    case IsDoneRole:
        return item.isDone();
    default:
        return QVariant();
    }
}

bool TodoModel::setData(const QModelIndex &index, const QVariant &value, int role)
{
    if(!index.isValid())
        return false;

    TodoItem &item = pTodoList[index.row()];

    switch (role) {
    case ContentRole:
        return item.setContent(value.toString());
    case IsDoneRole:
        return item.setIsDone(value.toBool());
    default:
        return false;
    }

}

void TodoModel::addItem()
{
    beginInsertRows(QModelIndex(), rowCount(), rowCount());
    pTodoList.append(TodoItem(""));
    endInsertRows();
}

void TodoModel::removeItem(const int &index)
{
    if (index < 0 || index >= pTodoList.count())
        return;
    beginRemoveRows(QModelIndex(), index, index);
    pTodoList.remove(index,1);
    // delete pTodoList.takeAt(index);
    endRemoveRows();
}

QString TodoModel::filePath() const
{
    return pFilePath;
}

void TodoModel::setFilePath(const QString &filePath)
{
    if(pFilePath == filePath)
        return;
    pFilePath = filePath;

    loadFromFile();

    emit filePathChanged();
}

void TodoModel::saveToFile()
{
    QFile saveDoc(pFilePath);
    if(!saveDoc.open(QIODevice::WriteOnly|QIODevice::Truncate)){
        qWarning("Could not open this file!");
        return ;
    }

    QJsonObject rootObject;
    QJsonArray todoListArr;

    for(const TodoItem &item : std::as_const(pTodoList)){

        QJsonObject itemObject;
        itemObject["content"] = item.content();
        itemObject["isDone"] = item.isDone();
        todoListArr.append(itemObject);
    }
    // Nếu danh sách rỗng, tạo cấu trúc mặc định
    if (pTodoList.isEmpty()) {
        QJsonObject defaultItem;
        defaultItem["content"] = "Example Task";
        defaultItem["isDone"] = false;
        todoListArr.append(defaultItem);
    }

    rootObject["todolist"] = todoListArr;

    saveDoc.write(QJsonDocument(rootObject).toJson());
    saveDoc.close();

}

QHash<int, QByteArray> TodoModel::roleNames() const
{
    QHash<int, QByteArray> roles;
    roles[ContentRole] = "content";
    roles[IsDoneRole] = "isDone";
    return roles;
}

void TodoModel::loadFromFile()
{
    QFile loadDoc(pFilePath);

    if (!loadDoc.exists()) {
        qWarning() << "File does not exist. Creating a default JSON file.";
        saveToFile(); // Tạo file JSON mặc định
        return;
    }

    if( !loadDoc.open(QIODevice::ReadOnly)){
        qWarning("Could not open file");
        return;
    };

    QByteArray data = loadDoc.readAll();
    loadDoc.close();

    QJsonDocument document = QJsonDocument::fromJson(data);
    if(document.isObject()){
        qWarning("Invalid Json fomart!");
        return;
    };

    QJsonObject rootObject = document.object();

    if(!rootObject.contains("todolist")||rootObject["todolist"].isArray()){
        qWarning("JSON does not contain todolist");
        return;
    }
    QJsonArray jsonArr = rootObject["todolist"].toArray();

    beginResetModel();
    pTodoList.clear();
    for(const QJsonValue &value : jsonArr){

        if(value.isObject()){

            QJsonObject jsonObject = value.toObject();
            QString content = jsonObject["content"].toString();
            bool isDone = jsonObject["isDone"].toBool();
            pTodoList.append(TodoItem(content, isDone));
        }
    }
    endResetModel();
}
