cmake_minimum_required(VERSION 3.16)

project(MessageApp VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 6.5 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.5)

qt_add_executable(appMessageApp
    main.cpp
)

qt_add_qml_module(appMessageApp
    URI MessageApp
    VERSION 1.0
    QML_FILES
        Main.qml
        QML_FILES MainWindow.qml
        QML_FILES Contacts/ContactsView.qml
        RESOURCES Assets/Images/avatar.jpg Assets/Images/background.png
        QML_FILES Contacts/Components/Background.qml
        QML_FILES Contacts/Components/Header.qml
        QML_FILES Contacts/Components/ContactList.qml
        RESOURCES Assets/Images/menu.png Assets/Images/search.png
        QML_FILES Contacts/Components/ContactDelegate.qml
        QML_FILES OpenedChat/OpenedChatView.qml
        QML_FILES OpenedChat/Components/ChatHeader.qml
        RESOURCES Assets/Images/previous.png
        RESOURCES Assets/Images/previous2.png
        QML_FILES OpenedChat/Components/ChatInput.qml
        RESOURCES Assets/Images/send.png
        QML_FILES OpenedChat/Components/ChatThread.qml
        QML_FILES OpenedChat/Components/ChatBubble.qml
        SOURCES client.h client.cpp
        QML_FILES LoginForm.qml
        QML_FILES Contacts/vd.qml
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appMessageApp PROPERTIES
#    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appMessageApp
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appMessageApp
    PRIVATE Qt6::Quick
)

include(GNUInstallDirs)
install(TARGETS appMessageApp
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
