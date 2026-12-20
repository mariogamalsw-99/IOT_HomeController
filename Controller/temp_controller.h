#ifndef TEMP_CONTROLLER_H
#define TEMP_CONTROLLER_H

#include <QObject>
#include <QtQml/qqmlregistration.h>

#define MIN_TEMP 16.0
#define MAX_TEMP 35.0
class Temp_controller : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(double roomTemp READ roomTemp  NOTIFY roomTempChanged  FINAL)
    Q_PROPERTY(double targetTemp READ targetTemp WRITE settargetTemp  NOTIFY targetTempChanged  FINAL)
    Q_PROPERTY(double minTemp READ minTemp CONSTANT  FINAL)
    Q_PROPERTY(double maxTemp READ maxTemp CONSTANT  FINAL)
public:
    explicit Temp_controller(QObject *parent = nullptr);
    double roomTemp() const;
    double targetTemp() const;
    double minTemp() const;
    double maxTemp() const;
public slots:
    void settargetTemp(double);
signals:
    void roomTempChanged();
    void targetTempChanged();
private:
   double m_rootTemp;
   double  m_targetTemp;
};

#endif // TEMP_CONTROLLER_H
