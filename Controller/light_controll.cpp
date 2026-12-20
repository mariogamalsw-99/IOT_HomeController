#include "light_controll.h"
#include <QtMinMax>
#include <QtNumeric>
#include <qdebug.h>
Light_Controll::Light_Controll(QObject *parent)
    : QObject{parent}
{}

bool Light_Controll::lightState() const
{
    return m_lightState;
}

void Light_Controll::setLightState(bool newState)
{
    if(m_lightState == newState)return;
    m_lightState=newState;
    emit lightStateChanged();
    qDebug()<<"new Light state value"<<(m_lightState?"true":"false");

}

float Light_Controll::britness() const
{
    return m_britness;
}

void Light_Controll::setBritness(float newBrit)
{
    newBrit=qBound(0.0,newBrit,100.0);
    if(qFuzzyCompare(newBrit,m_britness)) return;

    m_britness=newBrit;
    emit britnessChanged();
        qDebug()<<"new Light britness value"<<m_britness;
}
