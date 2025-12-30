cmake_minimum_required(VERSION 3.16)

project(ex_2 VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appex_2
    main.cpp
)

qt_add_qml_module(appex_2
    URI ex_2
    VERSION 1.0
    QML_FILES
        Main.qml
    RESOURCES
        assets/img/ex.jpg
        assets/img/1.jpg
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appex_2 PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appex_2
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appex_2
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appex_2
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
