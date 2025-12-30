cmake_minimum_required(VERSION 3.16)

project(ex-custom-signals-slots LANGUAGES CXX)

set(CMAKE_AUTOUIC ON)
set(CMAKE_AUTOMOC ON)
set(CMAKE_AUTORCC ON)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(QT NAMES Qt6 Qt5 REQUIRED COMPONENTS Core)
find_package(Qt${QT_VERSION_MAJOR} REQUIRED COMPONENTS Core)

add_executable(ex-custom-signals-slots
  main.cpp
  stopwatch.h stopwatch.cpp



)
target_link_libraries(ex-custom-signals-slots Qt${QT_VERSION_MAJOR}::Core)

include(GNUInstallDirs)
install(TARGETS ex-custom-signals-slots
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
