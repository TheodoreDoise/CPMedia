ARCHS = armv7
TARGET = iphone:clang:latest:6.0
include $(THEOS)/makefiles/common.mk
TWEAK_NAME = CPVideoAutoplay
CPVideoAutoplay_FILES = Tweak.x
include $(THEOS_MAKE_PATH)/tweak.mk
