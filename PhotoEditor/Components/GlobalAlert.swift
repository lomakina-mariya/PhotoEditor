//
//  GlobalAlert.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation
import SwiftUI

struct GlobalAlert: ViewModifier {
    @ObservedObject var manager: AlertManager
    
    func body(content: Content) -> some View {
        content
            .alert(manager.title, isPresented: $manager.isPresented) {
                Button("OK") {
                    manager.action?()
                }
            } message: {
                Text(manager.message)
            }
    }
}

extension View {
    func globalAlert(manager: AlertManager) -> some View {
        self.modifier(GlobalAlert(manager: manager))
    }
}
