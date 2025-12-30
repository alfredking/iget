//
//  HYXiaoLiRobotSmartTalkVC.m
//  HYSecurityDeviceComponent
//
//  Created by alfredking－cmcc on 2024/12/3.
//

#import "HYXiaoLiRobotSmartTalkVC.h"
#import "HYXiaoLiRobotAudioPlayer.h"
#import "HYXiaoLiRobotAudioRecorder.h"

@import Masonry;

#define SHEET_VIEW_HEIGHT (326 + HYDevice_SafeArea_BottomHeight)
#define talkCommandId 0xC2
#define talkKey 0x07
@interface HYXiaoLiRobotSmartTalkVCTransitioning : NSObject <UIViewControllerAnimatedTransitioning>
@property (nonatomic, assign) BOOL presenting;  //是否在弹出还是在消失

@end



@interface HYXiaoLiRobotSmartTalkVC () <UIViewControllerTransitioningDelegate>

@property (nonatomic, strong) UIButton       *talkButton;
@property (nonatomic, strong) UIButton       *closeButton;
@property(nonatomic,strong) HYXiaoLiRobotAudioPlayer *audioPlayer;
@property(nonatomic,strong) HYXiaoLiRobotAudioRecorder *audioRecorder;


@end

@implementation HYXiaoLiRobotSmartTalkVC

- (instancetype)init {
    self = [super init];
    if (self) {
        self.modalPresentationStyle = UIModalPresentationOverCurrentContext;
        self.transitioningDelegate = self;
           
    }
    return self;
}


- (void)dismissVC
{
    [self dismissViewControllerAnimated:NO completion:nil];
    

}

- (void)viewDidLoad {
    [super viewDidLoad];
    [self configView];
    UILongPressGestureRecognizer *longPress = [[UILongPressGestureRecognizer alloc] initWithTarget:self action:@selector(handleLongPress:)];
    [self.talkButton addGestureRecognizer:longPress];

    [[NSNotificationCenter defaultCenter] addObserver:self selector:@selector(receiveTalkData:) name:@"HYXiaoLiRobotAudioRecorderNotification" object:nil ];
}


- (void)configView {
    self.view.backgroundColor = [UIColor whiteColor];
    [self.view addSubview:self.talkButton];
    [self.view addSubview:self.closeButton ];
    
    [self.talkButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(100);
        make.left.offset(100);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
    
    [self.closeButton mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.offset(100);
        make.left.offset(200);
        make.size.mas_equalTo(CGSizeMake(40, 40));
    }];
    
   
    
    
    
    
}



#pragma mark - Event



- (void)closeBtnClicked {
    [self dismissViewControllerAnimated:YES completion:nil];
    self.cancelBlock ? self.cancelBlock() : nil;
}

- (void)talkButtonClicked:(UIButton *)sender
{
    if(sender.selected == NO )
    {
        [self.audioRecorder startRecording];
        sender.selected = YES;
    
    }
    else
    {
        
        [self.audioRecorder stopRecording];
        [self.audioPlayer stop];
        sender.selected = NO;
    }
    
}
        


#pragma mark - Getter



- (UIButton *)talkButton
{
    if (!_talkButton)
    {
        _talkButton = [[UIButton alloc]init];
        _talkButton.backgroundColor = [UIColor redColor];
        [_talkButton addTarget:self action:@selector(talkButtonClicked:) forControlEvents:UIControlEventTouchUpInside];
    }
    return _talkButton;
}

- (UIButton *)closeButton
{
    if (!_closeButton) {
        _closeButton = [[UIButton alloc]init];
        _closeButton.backgroundColor = [UIColor greenColor];
        [_closeButton addTarget:self action:@selector(closeBtnClicked) forControlEvents:UIControlEventTouchUpInside];



    }
    return _closeButton;
}


- (void)dealloc
{
    [self.audioRecorder stopRecording];
    [self.audioPlayer stop];
    

}


-(void)receiveTalkData:(NSNotification *)notification
{
    NSDictionary *userInfo = notification.object;
    NSData *receiveData = [userInfo valueForKey:@"data"];
    if (receiveData)
    {
        [self.audioPlayer  playWithData:receiveData];
        NSLog(@"receive data is %@",receiveData);
        NSError *error;

    }
}

-(HYXiaoLiRobotAudioPlayer *)audioPlayer
{
    if (!_audioPlayer) {
        _audioPlayer = [[HYXiaoLiRobotAudioPlayer alloc]init];
    }
    return _audioPlayer;
}

-(HYXiaoLiRobotAudioRecorder *)audioRecorder
{
    if (!_audioRecorder) {
        _audioRecorder = [[HYXiaoLiRobotAudioRecorder alloc]init];
    }
    return _audioRecorder;
}


@end
