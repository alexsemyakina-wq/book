#include <QScopedPointer>
#include <QGuiApplication>
#include <QQuickView>

#include <auroraapp.h>

int main(int argc, char *argv[])
{
    QScopedPointer<QGuiApplication> application(Aurora::Application::application(argc, argv));
    application->setOrganizationName(QStringLiteral("ru.template"));
    application->setApplicationName(QStringLiteral("Book"));

    QScopedPointer<QQuickView> view(Aurora::Application::createView());

    view->setSource(Aurora::Application::pathTo(QStringLiteral("qml/Book.qml")));
    view->show();

    return application->exec();
}
