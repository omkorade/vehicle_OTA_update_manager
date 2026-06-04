QT += widgets sql network
CONFIG += c++17

TARGET = VehicleOTAUpdateManager
TEMPLATE = app

SOURCES += \
    src/main.cpp \
    src/backend/OtaBackend.cpp \
    src/ui/LoginDialog.cpp \
    src/ui/MainWindow.cpp

HEADERS += \
    src/backend/OtaBackend.h \
    src/backend/UpdatePackage.h \
    src/backend/Vehicle.h \
    src/ui/LoginDialog.h \
    src/ui/MainWindow.h
