#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QTimer> // ضروري للتحريك
#include <QDebug>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);

    QQmlApplicationEngine engine;


    engine.loadFromModule("first_Qt_prj", "Main");

    QTimer gameTimer;
    QObject::connect(&gameTimer, &QTimer::timeout, [&]() {
    });

    gameTimer.start(16); // ابدأ التحديث (16ms = 60 FPS)

    return app.exec(); // هذا هو الـ Loop الحقيقي والوحيد الذي نحتاجه
}