#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <calculator.h>
#include <QQmlContext>
int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    Calculator calculator;
    QQmlApplicationEngine engine;
    engine.rootContext()->setContextProperty("calculator", &calculator);
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("calculator_demo", "Main");

    return app.exec();
}
