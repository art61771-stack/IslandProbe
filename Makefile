TARGET := iphone:clang:16.5:14.0
ARCHS = arm64e
THEOS_PACKAGE_SCHEME = rootless
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = IslandProbe
IslandProbe_FILES = Tweak.xm
IslandProbe_CFLAGS = -fobjc-arc
IslandProbe_FRAMEWORKS = UIKit Foundation QuartzCore
IslandProbe_LDFLAGS = -Wl,-undefined,dynamic_lookup
BUNDLE_NAME = islandprobeprefs
islandprobeprefs_FILES = Prefs/IslandProbePrefsController.m
islandprobeprefs_FRAMEWORKS = UIKit Foundation
islandprobeprefs_PRIVATE_FRAMEWORKS = Preferences
islandprobeprefs_INSTALL_PATH = /Library/PreferenceBundles
islandprobeprefs_CFLAGS = -fobjc-arc
islandprobeprefs_LDFLAGS = -Wl,-undefined,dynamic_lookup
include $(THEOS_MAKE_PATH)/tweak.mk
include $(THEOS_MAKE_PATH)/bundle.mk
after-stage::
	mkdir -p "$(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences"
	cp Resources/IslandProbe.plist "$(THEOS_STAGING_DIR)/Library/PreferenceLoader/Preferences/IslandProbe.plist"
