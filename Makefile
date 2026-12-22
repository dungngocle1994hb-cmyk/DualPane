TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DualPane
DualPane_FILES = Tweak.xm DP/DPSplitContainerView.m
DualPane_CFLAGS = -fobjc-arc -Wno-deprecated-declarations
DualPane_FRAMEWORKS = UIKit
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS_MAKE_PATH)/tweak.mk
