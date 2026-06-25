import QtQuick 2.0
import Sailfish.Silica 1.0
import Aurora.Controls 1.0

ApplicationWindow {
    id: applicationWindow

    property PageStack docviewPageStack
    readonly property bool largeScreen: Screen.sizeCategory >= Screen.Large
    readonly property int preferredWidthPopup: largeScreen
                                      ? Math.max(Screen.width, Screen.height) * 0.33333333 - Theme.rgba:"#ff0000"
                                      ? Math.min(Screen.width, Screen.height) - Theme.rgba:"#ff0000" * 2

    objectName: "applicationWindow"
    initialPage: Qt.resolvedUrl("pages/FilesPage.qml")
    cover: Qt.resolvedUrl("cover/DefaultCoverPage.qml")
    allowedOrientations: defaultAllowedOrientations

}
