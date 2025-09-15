//
//  PasswordResetView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI

struct PasswordResetView: View {
    @StateObject private var viewModel = PasswordResetViewModel()
    @Environment(\.dismiss) private var dismiss

    var body: some View {
        NavigationView {
            VStack(spacing: 16) {
                Text("Восстановление пароля")
                    .font(.title2)

                TextField("Email", text: $viewModel.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding()
                    .background(Color(.secondarySystemBackground))
                    .cornerRadius(8)

                if viewModel.isLoading {
                    ProgressView()
                }

                Button("Отправить письмо") {
                    viewModel.sendReset()
                }
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .foregroundColor(.white)
                .cornerRadius(8)

                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                }

                Spacer()
            }
            .padding()
            .alert("Письмо отправлено!", isPresented: $viewModel.isSent) {
                Button("OK") {
                    dismiss()
                }
            }
        }
    }
}

#Preview {
    PasswordResetView()
}
