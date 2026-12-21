QT -= gui

TEMPLATE = lib
DEFINES += SUBMODULAR2_LIBRARY

CONFIG += c++17
TARGET = submodular2
# You can make your code fail to compile if it uses deprecated APIs.
# In order to do so, uncomment the following line.
#DEFINES += QT_DISABLE_DEPRECATED_BEFORE=0x060000    # disables all the APIs deprecated before Qt 6.0.0

SOURCES += \
    # demo1_0.cpp \
    # demo1_1.cpp \
    demo2/demo2_0.cpp \
    demo2/demo2_1.cpp \
    # demo2_0.cpp \
    # demo2_1.cpp \
    submodular2.cpp

HEADERS += \
    # demo1_0.h \
    # demo1_1.h \
    demo2/demo2_0.h \
    demo2/demo2_1.h \
    # demo2_0.h \
    # demo2_1.h \
    submodular2_global.h \
    submodular2.h

INCLUDEPATH += $$PWD/demo1 # 工程编译时，会去INCLUDEPATH列表下的目录搜索文件
include ($$PWD/demo1/demo1.pri) # include()包含的文件会显示在工程结构图中

DESTDIR += ../../bin

BUILD_DIR = build
# 设置中间文件目录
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
