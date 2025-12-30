//
//  HYXiaoLiRobotSmartTalkVC.h
//  HYSecurityDeviceComponent
//
//  Created by alfredking－cmcc on 2024/12/3.
//
#import <UIKit/UIKit.h>

NS_ASSUME_NONNULL_BEGIN

@interface HYXiaoLiRobotSmartTalkVC : UIViewController

@property (nonatomic, copy) void(^clickBlock)(NSInteger index);
@property (nonatomic, copy) void(^cancelBlock)(void);    //点击x或者空白处弹窗消失

@end

NS_ASSUME_NONNULL_END
