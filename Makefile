# iOS 6 编译目标：使用 iPhoneOS 6.1 SDK，最低部署版本 6.0
TARGET = iphone:clang:6.1:6.0
# iOS 6 设备均为 32 位，不存在 arm64
ARCHS = armv7
THEOS_BUILD_DIR = debs
# 这份 2014 年的代码在新版 clang 下会有大量告警（如未使用变量），关闭 -Werror 才能编过
GO_EASY_ON_ME = 1

include $(THEOS)/makefiles/common.mk

export VERSION=1.0.7



TWEAK_NAME = OSExperience

OSExperience_CFLAGS += -DVERSION=\"$(VERSION)\"

OSExperience_FILES += $(wildcard tutorial/*.x) $(wildcard missioncontrol/*.xm) Hooks.xm $(wildcard *.m) $(wildcard missioncontrol/*.m) $(wildcard missioncontrol/*.mm) $(wildcard explorer/*.c) $(wildcard launchpad/*.m)
OSExperience_CFLAGS += -Wno-deprecated-declarations
OSExperience_FRAMEWORKS += UIKit QuartzCore CoreGraphics IOKit Security CoreText
# SpringBoardFoundation 是 iOS 7 才有的框架，iOS 6.1 SDK 里不存在；
# 代码里的 SBFakeStatusBarView / SBFStaticWallpaperView 都是 objc_getClass 运行时获取，无需链接
OSExperience_PRIVATE_FRAMEWORKS += AppSupport GraphicsServices BackBoardServices
OSExperience_LIBRARIES += rocketbootstrap objcipc MobileGestalt
# 插件注入 SpringBoard，SBWallpaperImage 等私有类只存在于 SpringBoard 运行时，链接时按未定义符号放行
OSExperience_LDFLAGS += -undefined dynamic_lookup

include $(THEOS_MAKE_PATH)/tweak.mk

after-install::
	install.exec "killall -9 backboardd"

SUBPROJECTS += osexperienceprefs
include $(THEOS_MAKE_PATH)/aggregate.mk
