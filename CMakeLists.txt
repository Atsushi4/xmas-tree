cmake_minimum_required(VERSION 3.22)

project(xmastree LANGUAGES CXX)

if(NOT CMAKE_BUILD_TYPE AND NOT CMAKE_CONFIGURATION_TYPES)
    set(CMAKE_BUILD_TYPE Debug)
endif()

find_package(Qt6 6.12 REQUIRED COMPONENTS Quick)

qt_standard_project_setup(REQUIRES 6.12)

qt_add_executable(xmastree main.cpp)

set_source_files_properties(Ornaments.qml PROPERTIES QT_QML_SINGLETON_TYPE TRUE)

qt_add_qml_module(xmastree
    URI XmasTree
    QML_FILES
        Main.qml
        Tree.qml
        Star.qml
        Ornament.qml
        Ornaments.qml
        Snow.qml
)

# ホットリロードは QML デバッグ用のポートを使う。製品ビルドでは開けたくないので Debug に限る。
target_compile_definitions(xmastree PRIVATE $<$<CONFIG:Debug>:QT_QML_DEBUG>)

target_link_libraries(xmastree PRIVATE Qt6::Quick)
