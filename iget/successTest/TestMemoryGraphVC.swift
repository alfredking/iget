//
//  TestMemoryGraphViewController.swift
//  iget
//
//  Created by alfredking－cmcc on 2023/12/18.
//  Copyright © 2023 alfredking. All rights reserved.
//

import Foundation


class TestMemoryGraphVC: UIViewController {

    @IBOutlet weak var label: UILabel!

    var myView: MyMemoryGraphView?

    override func viewDidLoad() {
        super.viewDidLoad()
        myView = MyMemoryGraphView(action: testMethod)
        
//        myView = MyMemoryGraphView(){ [unowned self] in
//                    self.label.text = "haha"
//                }
    }

    func testMethod() {
        label.text = "haha"
    }

}
