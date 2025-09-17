//
//  LoginViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import Foundation
import FirebaseAuth
import GoogleSignIn
import FirebaseCore


@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    
    func login(completion: @escaping (Bool) -> Void) {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Введите email и пароль"
            completion(false)
            return
        }
        
        Task {
            do {
                isLoading = true
                errorMessage = nil
                _ = try await AuthService.shared.signIn(email: email, password: password)
                completion(true)
            } catch {
                errorMessage = error.localizedDescription
                completion(false)
            }
            isLoading = false
        }
    }
    
    func signInWithGoogle(presentingVC: UIViewController) async -> Bool {
        isLoading = true
        defer { isLoading = false }
        
        do {
            _ = try await AuthService.shared.signInWithGoogle(presentingVC: presentingVC)
            return true
        } catch {
            errorMessage = error.localizedDescription
            return false
        }
    }
}
