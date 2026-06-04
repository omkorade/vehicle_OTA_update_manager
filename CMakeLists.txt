cmake_minimum_required(VERSION 3.16)

project(VehicleOTAUpdateManager VERSION 2.0.0 LANGUAGES CXX)

set(CMAKE_CXX_STANDARD 17)
set(CMAKE_CXX_STANDARD_REQUIRED ON)
set(CMAKE_AUTOMOC ON)

find_package(Qt6 COMPONENTS Widgets Sql Network QUIET)
if(Qt6_FOUND)
    set(QT_PACKAGE Qt6)
else()
    find_package(Qt5 REQUIRED COMPONENTS Widgets Sql Network)
    set(QT_PACKAGE Qt5)
endif()

add_executable(VehicleOTAUpdateManager
    src/main.cpp
    src/backend/OtaBackend.cpp
    src/backend/OtaBackend.h
    src/backend/UpdatePackage.h
    src/backend/Vehicle.h
    src/ui/LoginDialog.cpp
    src/ui/LoginDialog.h
    src/ui/MainWindow.cpp
    src/ui/MainWindow.h
)

target_link_libraries(VehicleOTAUpdateManager PRIVATE
    ${QT_PACKAGE}::Widgets
    ${QT_PACKAGE}::Sql
    ${QT_PACKAGE}::Network
)

add_executable(VehicleAgentSimulator
    src/vehicle_agent/VehicleAgent.cpp
)

target_link_libraries(VehicleAgentSimulator PRIVATE
    ${QT_PACKAGE}::Network
)
