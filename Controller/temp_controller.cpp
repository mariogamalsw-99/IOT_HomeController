#include "temp_controller.h"
#include <QDebug>
Temp_controller::Temp_controller(QObject *parent)
    : QObject{parent}
{
    m_rootTemp=25;
    m_targetTemp=20;
}

double Temp_controller::roomTemp() const
{
    return m_rootTemp;
}

double Temp_controller::targetTemp() const
{
    return m_targetTemp;
}

double Temp_controller::minTemp() const
{
    return MIN_TEMP;
}

double Temp_controller::maxTemp() const
{
    return MAX_TEMP;
}

void Temp_controller::settargetTemp(double newTemp)
{
    newTemp=qBound(MIN_TEMP,newTemp,MAX_TEMP);
    if(qFuzzyCompare(newTemp,m_targetTemp)) return;

    m_targetTemp=newTemp;
    emit targetTempChanged();
    qDebug()<<"new Target Temp value"<<m_targetTemp;
}
