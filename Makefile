ARCHS = arm64 arm64e
TARGET = iphone:clang:latest:15.0

# Build with ROOTLESS=1 for Dopamine rootless, or ROOTHIDE=1 for RootHide.
ifeq ($(ROOTLESS),1)
THEOS_PACKAGE_SCHEME = rootless
endif
ifeq ($(ROOTHIDE),1)
THEOS_PACKAGE_SCHEME = roothide
endif

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = DeviceFaker
DeviceFaker_FILES = Tweak/Tweak.xm
DeviceFaker_CFLAGS = -fobjc-arc
DeviceFaker_FRAMEWORKS = Foundation
DeviceFaker_LOGOS_DEFAULT_GENERATOR = internal

BUNDLE_NAME = DeviceFakerPrefs
DeviceFakerPrefs_FILES = Preferences/DFRootListController.m
DeviceFakerPrefs_INFOPLIST = Preferences/Info.plist
DeviceFakerPrefs_FRAMEWORKS = UIKit
DeviceFakerPrefs_PRIVATE_FRAMEWORKS = Preferences
DeviceFakerPrefs_INSTALL_PATH = /Library/PreferenceBundles
DeviceFakerPrefs_CFLAGS = -fobjc-arc

APPLICATION_NAME = DeviceFakerApp
DeviceFakerApp_BUNDLEID = com.example.devicefaker.app
DeviceFakerApp_FILES = App/main.m App/AppDelegate.m App/MainViewController.m
DeviceFakerApp_CFLAGS = -fobjc-arc
DeviceFakerApp_FRAMEWORKS = UIKit
DeviceFakerApp_INFOPLIST = App/Info.plist
DeviceFakerApp_RESOURCE_FILES = App/AppIcon60x60@2x.png App/AppIcon60x60@3x.png
DeviceFakerApp_INSTALL_PATH = /Applications

include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk
include $(THEOS_MAKE_PATH)/application.mk
