//
//  MyMemoryGraphView.swift
//  iget
//
//  Created by alfredking－cmcc on 2023/12/18.
//  Copyright © 2023 alfredking. All rights reserved.
//

import Foundation

typealias MemoryGraphAction = () -> Void

class MyMemoryGraphView: UIView {

    var action: MemoryGraphAction?

    init(action: @escaping MemoryGraphAction) {
        self.action = action
        super.init(frame: CGRect.zero)
    }

    required init?(coder aDecoder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
}
