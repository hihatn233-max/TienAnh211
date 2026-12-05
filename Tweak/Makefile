ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0
INSTALL_TARGET_PROCESSES = FreeFire
THEOS_PACKAGE_SCHEME = rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = FFHack
FFHack_FILES = Tweak.xm ff_game.cpp FFOverlay.mm
FFHack_CFLAGS = -fobjc-arc -std=c++17
FFHack_FRAMEWORKS = UIKit Foundation QuartzCore
FFHack_PRIVATE_FRAMEWORKS = 

include $(THEOS_MAKE_PATH)/tweak.mk
