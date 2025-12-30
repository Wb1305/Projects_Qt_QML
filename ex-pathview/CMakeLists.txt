cmake_minimum_required(VERSION 3.16)

project(ex-pathview VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appex-pathview
    main.cpp
)

qt_add_qml_module(appex-pathview
    URI ex-pathview
    VERSION 1.0
    QML_FILES
        Main.qml
        RESOURCES
            assets/img/ex.jpg
            assets/img/1.jpg
            assets/img/background.png
            assets/img/largeArm.png
            assets/img/smallArm.png
            assets/img/clear-svgrepo-com.svg
            assets/img/clear.png
            assets/img/checked.svg
            assets/img/unchecked.svg
            assets/img/ball.png
            assets/img/rocket.png
            assets/img/book.svg
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appex-pathview PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appex-pathview
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appex-pathview
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appex-pathview
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
