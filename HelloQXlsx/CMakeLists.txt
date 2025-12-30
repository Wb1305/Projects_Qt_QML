cmake_minimum_required(VERSION 3.16)

project(HelloQXlsx VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)


cmake_minimum_required(VERSION 3.10)
project(HelloWorld)

set(CMAKE_CXX_STANDARD 17)

# =============================================

# Định nghĩa đường dẫn tới thư viện QXlsx
# set(QXLSX_PARENTPATH "../QXlsx")
# set(QXLSX_HEADERPATH "${QXLSX_PARENTPATH}/header")
# set(QXLSX_SOURCEPATH "${QXLSX_PARENTPATH}/source")

# Thêm thư mục header vào include directories
# include_directories(${QXLSX_HEADERPATH})

# Thêm các tệp nguồn của QXlsx vào dự án
# file(GLOB QXLSX_SOURCES "${QXLSX_SOURCEPATH}/*.cpp")

# Định nghĩa tệp nguồn chính của ứng dụng
# add_executable(appHelloQXlsx main.cpp ${QXLSX_SOURCES})


add_subdirectory(QXlsx)


# ==============================================

qt_add_executable(appHelloQXlsx
    main.cpp
)

qt_add_qml_module(appHelloQXlsx
    URI HelloQXlsx
    VERSION 1.0
    QML_FILES
        Main.qml
SOURCES QXlsx/header/xlsxabstractooxmlfile.h QXlsx/header/xlsxabstractooxmlfile_p.h QXlsx/header/xlsxabstractsheet.h QXlsx/header/xlsxabstractsheet_p.h QXlsx/header/xlsxcell.h QXlsx/header/xlsxcell_p.h QXlsx/header/xlsxcellformula.h QXlsx/header/xlsxcellformula_p.h QXlsx/header/xlsxcelllocation.h QXlsx/header/xlsxcellrange.h QXlsx/header/xlsxcellreference.h QXlsx/header/xlsxchart.h QXlsx/header/xlsxchart_p.h QXlsx/header/xlsxchartsheet.h QXlsx/header/xlsxchartsheet_p.h QXlsx/header/xlsxcolor_p.h QXlsx/header/xlsxconditionalformatting.h QXlsx/header/xlsxconditionalformatting_p.h QXlsx/header/xlsxcontenttypes_p.h QXlsx/header/xlsxdatavalidation.h QXlsx/header/xlsxdatavalidation_p.h QXlsx/header/xlsxdatetype.h QXlsx/header/xlsxdocpropsapp_p.h QXlsx/header/xlsxdocpropscore_p.h QXlsx/header/xlsxdocument.h QXlsx/header/xlsxdocument_p.h QXlsx/header/xlsxdrawing_p.h QXlsx/header/xlsxdrawinganchor_p.h QXlsx/header/xlsxformat.h QXlsx/header/xlsxformat_p.h QXlsx/header/xlsxglobal.h QXlsx/header/xlsxmediafile_p.h QXlsx/header/xlsxnumformatparser_p.h QXlsx/header/xlsxrelationships_p.h QXlsx/header/xlsxrichstring.h QXlsx/header/xlsxrichstring_p.h QXlsx/header/xlsxsharedstrings_p.h QXlsx/header/xlsxsimpleooxmlfile_p.h QXlsx/header/xlsxstyles_p.h QXlsx/header/xlsxtheme_p.h QXlsx/header/xlsxutility_p.h QXlsx/header/xlsxworkbook.h QXlsx/header/xlsxworkbook_p.h QXlsx/header/xlsxworksheet.h QXlsx/header/xlsxworksheet_p.h QXlsx/header/xlsxzipreader_p.h QXlsx/header/xlsxzipwriter_p.h QXlsx/source/xlsxabstractooxmlfile.cpp QXlsx/source/xlsxabstractsheet.cpp QXlsx/source/xlsxcell.cpp QXlsx/source/xlsxcellformula.cpp QXlsx/source/xlsxcelllocation.cpp QXlsx/source/xlsxcellrange.cpp QXlsx/source/xlsxcellreference.cpp QXlsx/source/xlsxchart.cpp QXlsx/source/xlsxchartsheet.cpp QXlsx/source/xlsxcolor.cpp QXlsx/source/xlsxconditionalformatting.cpp QXlsx/source/xlsxcontenttypes.cpp QXlsx/source/xlsxdatavalidation.cpp QXlsx/source/xlsxdatetype.cpp QXlsx/source/xlsxdocpropsapp.cpp QXlsx/source/xlsxdocpropscore.cpp QXlsx/source/xlsxdocument.cpp QXlsx/source/xlsxdrawing.cpp QXlsx/source/xlsxdrawinganchor.cpp QXlsx/source/xlsxformat.cpp QXlsx/source/xlsxmediafile.cpp QXlsx/source/xlsxnumformatparser.cpp QXlsx/source/xlsxrelationships.cpp QXlsx/source/xlsxrichstring.cpp QXlsx/source/xlsxsharedstrings.cpp QXlsx/source/xlsxsimpleooxmlfile.cpp QXlsx/source/xlsxstyles.cpp QXlsx/source/xlsxtheme.cpp QXlsx/source/xlsxutility.cpp QXlsx/source/xlsxworkbook.cpp QXlsx/source/xlsxworksheet.cpp QXlsx/source/xlsxzipreader.cpp QXlsx/source/xlsxzipwriter.cpp
RESOURCES QXlsx/cmake/modules/CPackConfig.cmake QXlsx/cmake/modules/qxlsx-config-version.cmake.in QXlsx/cmake/modules/qxlsx-config.cmake.in QXlsx/CMakeLists.txt QXlsx/QXlsx.pri QXlsx/QXlsx.pro
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
# set_target_properties(appHelloQXlsx PROPERTIES
# #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appHelloQXlsx
#     MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
#     MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
#     MACOSX_BUNDLE TRUE
#     WIN32_EXECUTABLE TRUE
# )

if(APPLE)
    set_target_properties(appHelloQXlsx PROPERTIES
        MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appHelloQXlsx
        MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
        MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
        MACOSX_BUNDLE TRUE
    )
elseif(WIN32)
    set_target_properties(appHelloQXlsx PROPERTIES
        WIN32_EXECUTABLE TRUE
    )
endif()

target_link_libraries(appHelloQXlsx
    PRIVATE Qt6::Quick
    PRIVATE QXlsx::QXlsx
)

include(GNUInstallDirs)
install(TARGETS appHelloQXlsx
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
