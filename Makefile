ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
THEOS_PACKAGE_SCHEME = rootless
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = SuboTap
SuboTap_FILES = main.mm menu.mm esp.mm aim.mm FloatingButton.mm
SuboTap_CFLAGS = -fobjc-arc -std=c++17 -Wno-unused-function -Wno-unused-variable
SuboTap_FRAMEWORKS = UIKit Foundation

include $(THEOS_MAKE_PATH)/tweak.mk
