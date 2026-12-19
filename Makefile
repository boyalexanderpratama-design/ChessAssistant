TARGET := iphone:clang:latest:15.0
ARCHS := arm64
THEOS_PACKAGE_SCHEME := rootless

include $(THEOS)/makefiles/common.mk

TWEAK_NAME := ChessAssistant
ChessAssistant_FILES := Tweak.xm
ChessAssistant_CFLAGS := -fobjc-arc
ChessAssistant_FRAMEWORKS := Foundation UIKit

include $(THEOS_MAKE_PATH)/tweak.mk
