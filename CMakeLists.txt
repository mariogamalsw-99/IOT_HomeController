cmake_minimum_required(VERSION 3.16)

project(IOT_controller VERSION 0.1 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD_REQUIRED ON)

find_package(Qt6 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.10)

# Content of downloaded design from Figma to Qt or similar
if(EXISTS "${CMAKE_CURRENT_LIST_DIR}/importedcontent/CMakeLists.txt")
    add_subdirectory(${CMAKE_CURRENT_LIST_DIR}/importedcontent)
endif()

qt_add_executable(appIOT_controller
    main.cpp
)

qt_add_qml_module(appIOT_controller
    URI IOT_controller
    QML_FILES
    Main.qml
    Qml_items/LightCard.qml
    Qml_items/TempCard.qml
    SOURCES Controller/light_controll.h Controller/light_controll.cpp
    Controller/temp_controller.h Controller/temp_controller.cpp
)

# Qt for iOS sets MACOSX_BUNDLE_GUI_IDENTIFIER automatically since Qt 6.1.
# If you are developing for iOS or macOS you should consider setting an
# explicit, fixed bundle identifier manually though.
set_target_properties(appIOT_controller PROPERTIES
    #    MACOSX_BUNDLE_GUI_IDENTIFIER com.example.appIOT_controller
    MACOSX_BUNDLE_BUNDLE_VERSION ${PROJECT_VERSION}
    MACOSX_BUNDLE_SHORT_VERSION_STRING ${PROJECT_VERSION_MAJOR}.${PROJECT_VERSION_MINOR}
    MACOSX_BUNDLE TRUE
    WIN32_EXECUTABLE TRUE
)

target_link_libraries(appIOT_controller
    PRIVATE Qt6::Quick
)

install(TARGETS appIOT_controller
    BUNDLE DESTINATION .
    LIBRARY DESTINATION ${CMAKE_INSTALL_LIBDIR}
    RUNTIME DESTINATION ${CMAKE_INSTALL_BINDIR}
)
