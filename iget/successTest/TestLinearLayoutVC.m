//
//  TestLinearLayoutVC.m
//  iget
//
//  Created by alfredking－cmcc on 2024/5/18.
//  Copyright © 2024 alfredking. All rights reserved.
//

#import "TestLinearLayoutVC.h"
#import "Masonry.h"
@interface TestLinearLayoutVC ()

@property (nonatomic,strong)UIView *view1;
@property (nonatomic,strong)UIView *view2;

@end

@implementation TestLinearLayoutVC

- (void)viewDidLoad {
    [super viewDidLoad];
    self.view.backgroundColor = [UIColor whiteColor];
    _view1 = [[UIView alloc]initWithFrame:CGRectMake(50, 50, 200, 200)];
    _view1.backgroundColor = [UIColor redColor];
    
    _view2 = [[UIView alloc]initWithFrame:CGRectMake(50, 300, 200, 200)];
    _view2.backgroundColor = [UIColor redColor];
    
    [self.view addSubview:_view1];
    [self.view addSubview:_view2];
    [_view2 mas_makeConstraints:^(MASConstraintMaker *make) {
        make.top.mas_equalTo(self.view1.mas_bottom).offset(10);
        make.left.mas_equalTo(self.view1);
        make.size.mas_equalTo(CGSizeMake(200, 200));
    }];
}

- (void)touchesBegan:(NSSet<UITouch *> *)touches withEvent:(UIEvent *)event
{
    _view1.frame = CGRectMake(50, 50, 200, 300);
}

@end
