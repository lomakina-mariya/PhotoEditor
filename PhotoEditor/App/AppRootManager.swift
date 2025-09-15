//
//  AppRootManager.swift
//  PhotoEditor
//
//  Created by Mariya on 16.09.2025.
//

import Foundation
import SwiftUI
import FirebaseAuth

enum AuthState {
    case loggedIn
    case login
    case registration
}

class AppRootManager: ObservableObject {
    @Published var authState: AuthState = .login
    
    init() {
        checkAuthStatus()
    }
    
    func checkAuthStatus() {
        if Auth.auth().currentUser != nil {
            authState = .loggedIn
        } else {
            authState = .login
        }
    }
    
    func goToRegistration() {
        authState = .registration
    }
    
    func goToLogin() {
        authState = .login
    }
    
    func signOut() {
        do {
            try Auth.auth().signOut()
            authState = .login
        } catch {
            print("Ошибка выхода: \(error.localizedDescription)")
        }
    }
}
