// iOS 6 时代的 Preferences 私有框架头文件（取自 theos/headers @ 86b3464f，2014-04-26）。
// 新版 Theos 自带的 Preferences 头用了 API_AVAILABLE、轻量泛型等 iOS 6.1 SDK 不支持的特性，
// 因此这里放一份当年的版本，CI 会把它安装到 $THEOS/include 下，优先于 vendor/include 被使用。
#import <UIKit/UIKit.h>

#import <Preferences/PSViewController.h>
#import <Preferences/PSListController.h>
#import <Preferences/PSRootController.h>
#import <Preferences/PSSpecifier.h>
#import <Preferences/PSTableCell.h>
#import <Preferences/PSControlTableCell.h>
#import <Preferences/PSSliderTableCell.h>
