cmake_minimum_required(VERSION 3.16)

project(QuickNorthKorea VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTORCC ON)

find_package(Qt6 REQUIRED COMPONENTS Quick QuickControls2 Multimedia MultimediaWidgets)

qt_standard_project_setup(REQUIRES 6.8)

qt_add_executable(QuickNorthKorea
    main.cpp
    platform/resource.h
    platform/Resource.rc
)

qt_add_qml_module(QuickNorthKorea
    URI QuickNorthKorea
    QML_FILES
        Main.qml
        QML_FILES FullscreenWindow.qml
        RESOURCES ../assets/resources.qrc
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(QuickNorthKorea PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.QuickNorthKorea
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
    VERSION ${PROJECT_VERSION}
    QT_ANDROID_PACKAGE_SOURCE_DIR "${CMAKE_CURRENT_SOURCE_DIR}/../android"
    QT_ANDROID_PACKAGE_NAME "io.github.im0xlonger.quicknorthkorea"
    QT_ANDROID_APP_NAME "一键恩情"
    QT_ANDROID_APP_ICON "@drawable/ic_launcher"
    QT_ANDROID_VERSION_NAME "2.0.0"
    QT_ANDROID_VERSION_CODE 1
)

target_link_libraries(QuickNorthKorea
    PRIVATE Qt6::Quick
    PRIVATE Qt6::QuickControls2
    PRIVATE Qt6::Multimedia
    PRIVATE Qt6::MultimediaWidgets
)

include(GNUInstallDirs)
install(TARGETS QuickNorthKorea
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
