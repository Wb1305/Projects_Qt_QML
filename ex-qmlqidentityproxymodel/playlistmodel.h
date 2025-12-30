#ifndef PLAYLISTMODEL_H
#define PLAYLISTMODEL_H

#include <QAbstractListModel>

class PlayListModel : public QAbstractListModel
{
    Q_OBJECT

public:
    explicit PlayListModel(QObject *parent = nullptr);
    enum Roles{
        MediaTypeRole = Qt::UserRole,
        TitleRole,
        ProducerRole,
        DurationRole
    };
    Q_ENUM(Roles);
    int rowCount(const QModelIndex &parent = QModelIndex()) const override;
    QVariant data(const QModelIndex &index, int role = Qt::DisplayRole) const override;
    QHash<int, QByteArray> roleNames() const override;
private:
    struct Entry{

        QString mediatype;
        QString title;
        QString producer;
        int duration;
    };

    QVector<Entry> m_entries;
};

#endif // PLAYLISTMODEL_H
