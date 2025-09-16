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

    
    func register(completion: @escaping (_ success: Bool, _ error: String?) -> Void) {
        guard !email.isEmpty, !password.isEmpty, !confirmPassword.isEmpty else {
            errorMessage = "Заполните все поля"
            completion(false, errorMessage)
            return
        }

        guard password == confirmPassword else {
            errorMessage = "Пароли не совпадают"
            completion(false, errorMessage)
            return
        }

        Task {
            do {
                isLoading = true
                errorMessage = nil
                _ = try await AuthService.shared.signUp(email: email, password: password)
                try await AuthService.shared.sendEmailVerification()
                completion(true, nil)
            } catch let error as NSError {
                var errorMessage = error.localizedDescription
                if error.code == AuthErrorCode.emailAlreadyInUse.rawValue {
                    errorMessage = "Такой email уже используется"
                }
                completion(false, errorMessage)
            }
            isLoading = false
        }
    }
}
