//
//  RegisterView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

struct RegisterView: View {
    @StateObject private var viewModel = RegisterViewModel()

    var body: some View {
        VStack(spacing: 16) {
            Text("Регистрация")
                .font(.title)
                .padding(.bottom, 20)

            TextField("Email", text: $viewModel.email)
                .textContentType(.emailAddress)
                .keyboardType(.emailAddress)
                .autocapitalization(.none)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)

            SecureField("Пароль", text: $viewModel.password)
                .textContentType(.newPassword)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)

            SecureField("Подтверждение пароля", text: $viewModel.confirmPassword)
                .textContentType(.newPassword)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)

            if viewModel.isLoading {
                ProgressView()
            }

            Button(action: {
                viewModel.register()
            }) {
                Text("Зарегистрироваться")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.green)
                    .foregroundColor(.white)
                    .cornerRadius(8)
            }

            if let error = viewModel.errorMessage {
                Text(error)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
            }

            Spacer()
        }
        .padding()
        .alert("Регистрация успешна 🎉", isPresented: $viewModel.isRegistered) {
            Button("OK", role: .cancel) { }
        }
    }
}
