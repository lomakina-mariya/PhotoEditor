//
//  LoginView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

struct LoginView: View {
    @StateObject private var viewModel = LoginViewModel()
    @State private var showReset = false
    
    var body: some View {
        VStack(spacing: 16) {
            Text("Вход")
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
                .textContentType(.password)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)
            
            Button("Забыли пароль?") {
                showReset = true
            }
            .padding(.top, 8)
            
            if viewModel.isLoading {
                ProgressView()
            }
            
            Button(action: {
                viewModel.login()
            }) {
                Text("Войти")
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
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
        .sheet(isPresented: $showReset) {
            PasswordResetView()
        }
        .fullScreenCover(isPresented: $viewModel.isLoggedIn) {
            ScreenArcView()
            Text("Добро пожаловать! 🎉")
        }
    }
}
