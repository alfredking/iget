//
//  HYXiaoLiRobotAudioPlayer.h
//  HYSecurityDeviceComponent
//
//  Created by alfredking－cmcc on 2024/12/3.
//

#import <Foundation/Foundation.h>

NS_ASSUME_NONNULL_BEGIN

@interface HYXiaoLiRobotAudioPlayer : NSObject
// 播放的数据流数据
- (void)playWithData:(NSData *)data;
// 声音播放出现问题的时候可以重置一下
- (void)resetPlay;
// 停止播放
- (void)stop;


@end

NS_ASSUME_NONNULL_END
