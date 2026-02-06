//
//  SwiftUIView.swift
//  iget
//
//  Created by alfredking－cmcc on 2026/1/27.
//  Copyright © 2026 alfredking. All rights reserved.
//

import SwiftUI

class SwiftUIView: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        let contentView = ContentView()
        let hostController = UIHostingController(rootView: contentView)
        view.addSubview(hostController.view)
        hostController.view.frame = view.bounds
    }
}
