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
    @State private var validationEmailMessage: String? = nil
    @State private var validationPasswordMessage: String? = nil
    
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
            
            if let validationEmailMessage {
                Text(validationEmailMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multilineTextAlignment(.leading)
            }
            
            SecureField("Пароль", text: $viewModel.password)
                .textContentType(.password)
                .padding()
                .background(Color(.secondarySystemBackground))
                .cornerRadius(8)
                .onChange(of: viewModel.password) { _ in
                    validationPasswordMessage = dynamicPasswordError(viewModel.password)
                }
            
            if let validationPasswordMessage {
                Text(validationPasswordMessage)
                    .foregroundColor(.red)
                    .font(.caption)
                    .frame(maxWidth: .infinity, alignment: .leading)
                    .multilineTextAlignment(.leading)
            }
            
            Button("Забыли пароль?") {
                showReset = true
            }
            .padding(.top, 8)
            
            if viewModel.isLoading {
                ProgressView()
            }
            
            Button(action: {
                validationEmailMessage = nil
                
                if !isValidEmail(viewModel.email) {
                    validationEmailMessage = "Введите корректный email"
                    return
                }
                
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
    
    private func isValidEmail(_ email: String) -> Bool {
        let emailRegEx = #"^[A-Z0-9a-z._%+-]+@[A-Za-z0-9.-]+\.[A-Za-z]{2,}$"#
        return NSPredicate(format:"SELF MATCHES %@", emailRegEx).evaluate(with: email)
    }
    
    private func dynamicPasswordError(_ password: String) -> String? {
        guard password.count >= 3 else { return nil }
        
        if !containsUppercase(password) {
            return "Пароль должен содержать хотя бы одну заглавную букву"
        }
        if !containsLowercase(password) {
            return "Пароль должен содержать хотя бы одну строчную букву"
        }
        if password.count < 6 {
            return "Пароль должен быть не меньше 6 символов"
        }
        if !containsDigit(password) {
            return "Пароль должен содержать хотя бы одну цифру"
        }
        return nil
    }
    
    // MARK: - Проверка требований
    private func containsUppercase(_ text: String) -> Bool {
        let regex = ".*[A-Z]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
    private func containsLowercase(_ text: String) -> Bool {
        let regex = ".*[a-z]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
    private func containsDigit(_ text: String) -> Bool {
        let regex = ".*[0-9]+.*"
        return NSPredicate(format: "SELF MATCHES %@", regex).evaluate(with: text)
    }
}

