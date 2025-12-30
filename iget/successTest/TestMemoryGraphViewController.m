//
//  TestMemoryGraphViewController.m
//  iget
//
//  Created by alfredking－cmcc on 2023/12/16.
//  Copyright © 2023 alfredking. All rights reserved.
//

#import "TestMemoryGraphViewController.h"

@interface TestMemoryGraphViewController ()

@property (nonatomic,copy) void(^testBlock)(void);

@end

@implementation TestMemoryGraphViewController

- (void)viewDidLoad {
    [super viewDidLoad];
    __weak __typeof__(self) weakSelf = self;
    self.testBlock = ^{
        self.view.backgroundColor = [UIColor redColor];
    };
    self.testBlock();
}



@end
