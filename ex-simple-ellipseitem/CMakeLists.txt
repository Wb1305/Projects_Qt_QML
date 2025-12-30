cmake_minimum_required(VERSION 3.16)

project(ex-simple-ellipseitem VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appex-simple-ellipseitem
    main.cpp
)

qt_add_qml_module(appex-simple-ellipseitem
    URI ex-simple-ellipseitem
    VERSION 1.0
    QML_FILES
        Main.qml
        SOURCES ellipseitem.h ellipseitem.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appex-simple-ellipseitem PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appex-simple-ellipseitem
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appex-simple-ellipseitem
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appex-simple-ellipseitem
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
