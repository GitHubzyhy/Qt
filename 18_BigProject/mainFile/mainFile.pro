QT       += core gui

greaterThan(QT_MAJOR_VERSION, 4): QT += widgets

CONFIG += c++17

# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    main.cpp \
    mainwindow.cpp

HEADERS += \
    mainwindow.h

FORMS += \
    mainwindow.ui

# 启用自动依赖跟踪（INCLUDEPATH 自动同步到 DEPENDPATH）
CONFIG += depend_includepath
INCLUDEPATH += ../lib\
                ../include/submodular1\
                ../include/submodular2

LIBS += -L"../lib" \
    -lsubmodular1\
    -lsubmodular2

DESTDIR += ../bin
# 设置中间文件目录
BUILD_DIR = build
!exists($$BUILD_DIR): mkpath($$BUILD_DIR)
OBJECTS_DIR = $$BUILD_DIR/obj
MOC_DIR = $$BUILD_DIR/moc
RCC_DIR = $$BUILD_DIR/rcc
UI_DIR = $$BUILD_DIR/ui

# Default rules for deployment.
qnx: target.path = /tmp/$${TARGET}/bin
else: unix:!android: target.path = /opt/$${TARGET}/bin
!isEmpty(target.path): INSTALLS += target
