#ifndef LIGHT_CONTROLL_H
#define LIGHT_CONTROLL_H

#include <QObject>
#include <QtQml/qqmlregistration.h>

class Light_Controll : public QObject
{
    Q_OBJECT
    QML_ELEMENT
    Q_PROPERTY(bool lightState READ lightState  WRITE setLightState  NOTIFY lightStateChanged FINAL)
    Q_PROPERTY(float britness READ britness WRITE setBritness NOTIFY britnessChanged FINAL)
public:
    explicit Light_Controll(QObject *parent = nullptr);
    bool lightState() const;
    float britness() const;
public slots:
    void setLightState(bool);
    void setBritness(float);

signals:
    void lightStateChanged();
    void britnessChanged();
private:
    bool m_lightState;
    float m_britness;
};

#endif // LIGHT_CONTROLL_H
