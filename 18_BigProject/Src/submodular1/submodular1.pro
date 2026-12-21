QT -= gui

TEMPLATE = lib
DEFINES += SUBMODULAR1_LIBRARY

CONFIG += c++17
TARGET = submodular1
# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    submodular1.cpp

HEADERS += \
    submodular1_global.h \
    submodular1.h

DESTDIR += ../../bin#目标文件生成的位置
# 设置中间文件目录
BUILD_DIR = build
!exists($$BUILD_DIR): mkpath($$BUILD_DIR)
OBJECTS_DIR = $$BUILD_DIR/obj
MOC_DIR = $$BUILD_DIR/moc
RCC_DIR = $$BUILD_DIR/rcc
UI_DIR = $$BUILD_DIR/ui


# Default rules for deployment.
unix {
    target.path = /usr/lib
}
!isEmpty(target.path): INSTALLS += target
