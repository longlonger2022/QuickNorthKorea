#include <QGuiApplication>
#include <QQmlApplicationEngine>
#include <QQuickStyle>
#include <QIcon>
#include <QFont>

int main(int argc, char *argv[])
{
    QGuiApplication app(argc, argv);
    app.setWindowIcon(QIcon(":/assets/images/icon.png"));
#ifdef Q_OS_ANDROID
    QQuickStyle::setStyle("Material");
#else
    QQuickStyle::setStyle("FluentWinUI3");
#endif
    QFont defaultFont;
    defaultFont.setFamilies({
        "Maple Mono NF CN",
        "Maple Mono CN",
        "Maple Mono",
        "Microsoft YaHei UI",
        "Microsoft YaHei",
        "Noto Sans CJK SC",
        "Source Han Sans CN",
        "Segoe UI",
        "sans-serif"
    });
    app.setFont(defaultFont);

    QQmlApplicationEngine engine;
    QObject::connect(
        &engine,
        &QQmlApplicationEngine::objectCreationFailed,
        &app,
        []() { QCoreApplication::exit(-1); },
        Qt::QueuedConnection);
    engine.loadFromModule("QuickNorthKorea", "Main");

    return app.exec();
}
