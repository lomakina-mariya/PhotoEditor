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
    @State private var validationMessage: String? = nil
    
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
                validationMessage = nil
                
                if !isValidEmail(viewModel.email) {
                    validationMessage = "Введите корректный email"
                    return
                }
                
                if let passwordError = validatePassword(viewModel.password) {
                    validationMessage = passwordError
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

            if let validationMessage {
                Text(validationMessage)
                    .foregroundColor(.red)
                    .multilineTextAlignment(.center)
            } else if let error = viewModel.errorMessage {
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
    
    private func validatePassword(_ password: String) -> String? {
            if password.count < 6 {
                return "Пароль должен быть не меньше 6 символов"
            }
            
            let uppercaseRegEx = ".*[A-Z]+.*"
            let lowercaseRegEx = ".*[a-z]+.*"
            let digitRegEx = ".*[0-9]+.*"
            
            if !NSPredicate(format: "SELF MATCHES %@", uppercaseRegEx).evaluate(with: password) {
                return "Пароль должен содержать хотя бы одну заглавную букву"
            }
            if !NSPredicate(format: "SELF MATCHES %@", lowercaseRegEx).evaluate(with: password) {
                return "Пароль должен содержать хотя бы одну строчную букву"
            }
            if !NSPredicate(format: "SELF MATCHES %@", digitRegEx).evaluate(with: password) {
                return "Пароль должен содержать хотя бы одну цифру"
            }
            return nil
        }
}
