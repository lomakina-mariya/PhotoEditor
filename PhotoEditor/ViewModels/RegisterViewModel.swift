//
//  RegisterViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import Foundation
import FirebaseAuth

@MainActor
final class RegisterViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var password: String = ""
    @Published var confirmPassword: String = ""
    @Published var isLoading: Bool = false
    @Published var errorMessage: String?
    @Published var isRegistered: Bool = false

    func register() {
        guard !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            errorMessage = "Заполните все поля"
            return
        }

        guard password == confirmPassword else {
            errorMessage = "Пароли не совпадают"
            return
        }

        Task {
            do {
                isLoading = true
                errorMessage = nil
                _ = try await AuthService.shared.signUp(email: email, password: password)
                isRegistered = true
                try await AuthService.shared.sendEmailVerification()
            } catch let error as NSError {
                if error.code == AuthErrorCode.emailAlreadyInUse.rawValue {
                    print("Такой email уже используется")
                } else {
                    print("Ошибка: \(error.localizedDescription)")
                }
            }
            isLoading = false
        }
    }
}

