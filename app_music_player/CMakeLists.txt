cmake_minimum_required(VERSION 3.16)

project(app_music_player VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appapp_music_player
    main.cpp
)

qt_add_qml_module(appapp_music_player
    URI app_music_player
    VERSION 1.0
    QML_FILES
        Main.qml

        RESOURCES UI/assets/icon_home.png
RESOURCES UI/assets/icon_home.png
QML_FILES UI/components/NavButton.qml UI/components/PlaylistHeader.qml UI/components/TrackListDelegate.qml UI/components/TrendingDelegate.qml UI/views/CenterView.qml UI/views/LeftSidebar.qml UI/views/RightSidebar.qml
QML_FILES Constants.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appapp_music_player PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appapp_music_player
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appapp_music_player
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appapp_music_player
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
