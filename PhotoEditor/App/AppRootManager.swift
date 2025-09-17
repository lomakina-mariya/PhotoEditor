//
//  AppRootManager.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation
import SwiftUI
import FirebaseAuth

@MainActor
final class AppRootManager: ObservableObject {
    
    enum AuthState {
        case login
        case registration
        case loggedIn
        case loading 
    }
    
    @Published var authState: AuthState = .loading
    private var handle: AuthStateDidChangeListenerHandle?
    
    init() {
        handle = Auth.auth().addStateDidChangeListener { [weak self] _, user in
            guard let self else { return }
            
            if user != nil {
                self.authState = .loggedIn
            } else {
                self.authState = .login
            }
        }
    }
    
    deinit {
        if let handle {
            Auth.auth().removeStateDidChangeListener(handle)
        }
    }
}
