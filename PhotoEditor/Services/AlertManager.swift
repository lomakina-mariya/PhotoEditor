//
//  AlertManager.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation
import SwiftUI

class AlertManager: ObservableObject {
    @Published var isPresented: Bool = false
    @Published var title: String = ""
    @Published var message: String = ""
    var action: (() -> Void)? = nil
    
    func show(title: String, message: String, action: (() -> Void)? = nil) {
        self.title = title
        self.message = message
        self.action = action
        self.isPresented = true
    }
}
