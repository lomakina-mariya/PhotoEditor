//
//  LoginViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import Foundation
import FirebaseAuth

@MainActor
final class LoginViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isLoggedIn: Bool = false

    func login() {
        guard !email.isEmpty, !password.isEmpty else {
            errorMessage = "Введите email и пароль"
            return
        }

        Task {
            do {
                isLoading = true
                errorMessage = nil
                _ = try await AuthService.shared.signIn(email: email, password: password)
                isLoggedIn = true
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}
