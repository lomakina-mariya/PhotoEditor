//
//   PasswordResetViewModel.swift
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

    func sendReset() {
        guard !email.isEmpty else {
            errorMessage = "Введите email"
            return
        }

        Task {
            do {
                isLoading = true
                errorMessage = nil
                try await AuthService.shared.resetPassword(email: email)
                isSent = true
            } catch {
                errorMessage = error.localizedDescription
            }
            isLoading = false
        }
    }
}

