THEOS ?= $(HOME)/theos
TARGET := iphone:clang:latest:14.0
ARCHS = arm64
INSTALL_TARGET_PROCESSES = SpringBoard

include $(THEOS)/makefiles/common.mk

TWEAK_NAME = JOKERPLUS
JOKERPLUS_FILES = Tweak.xm
JOKERPLUS_CFLAGS = -fobjc-arc

include $(THEOS_MAKE_PATH)/tweak.mk
