//
//  PasswordResetViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation

@MainActor
final class PasswordResetViewModel: ObservableObject {
    @Published var email: String = ""
    @Published var isLoading = false
    @Published var errorMessage: String?
    @Published var isSent = false

    func sendReset(completion: @escaping (Bool, String?) -> Void) {
        guard !email.isEmpty else {
            completion(false, "Введите email")
            return
        }
        
        Task {
            do {
                isLoading = true
                defer { isLoading = false }
                try await AuthService.shared.resetPassword(email: email)
                completion(true, nil)
            } catch {
                completion(false, error.localizedDescription)
            }
        }
    }
}
