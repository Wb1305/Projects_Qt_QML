#ifndef TODOMODEL_H
#define TODOMODEL_H

#include "todoitem.h"
#include <QObject>
#include <QAbstractListModel>
#include <QFile>
#include <QJsonObject>
#include <QJsonArray>
#include <QJsonDocument>

class TodoModel : public QAbstractListModel
{
    Q_OBJECT
    Q_PROPERTY(QString filePath READ filePath WRITE setFilePath NOTIFY filePathChanged)
public:
    explicit TodoModel(QObject *parent = nullptr);
    enum TodoItemRoles{

        ContentRole = Qt::UserRole +1,
        IsDoneRole
    };

    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    bool setData(const QModelIndex &index, const QVariant &value, int role = Qt::EditRole) override;

    Q_INVOKABLE void addItem();
    Q_INVOKABLE void removeItem(const int &index);

    // làm viec với file .json

    QString filePath() const;
    void setFilePath(const QString &filePath);


    Q_INVOKABLE void saveToFile();

signals:
    void filePathChanged();

protected:
    QHash<int, QByteArray> roleNames() const override;

private:
    QList<TodoItem> pTodoList;
    QString pFilePath;

    void loadFromFile();

};

#endif // TODOMODEL_H
