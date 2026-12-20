#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include "Controller/light_controll.h"
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("IOT_controller", "Main");

    return QGuiApplication::exec();
}
