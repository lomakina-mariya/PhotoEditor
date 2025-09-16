//
//  RegisterView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

struct RegisterView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @EnvironmentObject var alertManager: AlertManager
    @StateObject private var viewModel = RegisterViewModel()
    
    @State private var validationEmailMessage: String?
    @State private var validationPasswordMessage: String?
    
    var body: some View {
        ZStack {
            
            LinearGradient(
                colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Text("Создайте аккаунт 🚀")
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)
                    .padding(.bottom, 30)
                    .padding(.top, 100)
                
                
                TextField("Email", text: $viewModel.email)
                    .padding()
                    .background(Color(.systemBackground).opacity(0.9))
                    .cornerRadius(12)
                    .shadow(radius: 2)
                
                if let validationEmailMessage {
                    Text(validationEmailMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else { EmptyView() }
                
                
                SecureField("Пароль", text: $viewModel.password)
                    .padding()
                    .background(Color(.systemBackground).opacity(0.9))
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .onChange(of: viewModel.password) { _ in
                        validationPasswordMessage = ValidationUtils.dynamicPasswordError(viewModel.password)
                    }
                
                
                SecureField("Подтверждение пароля", text: $viewModel.confirmPassword)
                    .padding()
                    .background(Color(.systemBackground).opacity(0.9))
                    .cornerRadius(12)
                    .shadow(radius: 2)
                    .onChange(of: viewModel.password) { _ in
                        validationPasswordMessage = ValidationUtils.dynamicPasswordError(viewModel.password)
                    }
                
                if let validationPasswordMessage {
                    Text(validationPasswordMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else { EmptyView() }
                
                if viewModel.isLoading {
                    ProgressView()
                }
                
                
                Button {
                    validationEmailMessage = nil
                    validationPasswordMessage = ValidationUtils.dynamicPasswordError(viewModel.password)
                    
                    if !ValidationUtils.isValidEmail(viewModel.email) {
                        validationEmailMessage = "Введите корректный email"
                        return
                    }
                    
                    if let passwordError = ValidationUtils.dynamicPasswordError(viewModel.password) {
                        validationPasswordMessage = passwordError
                        return
                    }
                    
                    if viewModel.password != viewModel.confirmPassword {
                        validationPasswordMessage = "Пароли не совпадают"
                        return
                    }
                    
                    viewModel.register { success, error in
                        if let error {
                            alertManager.show(title: "❌ Ошибка", message: error)
                        } else {
                            alertManager.show(title: "Успешно 🎉", message: "Проверьте почту для подтверждения")
                        }
                    }
                } label: {
                    Text("Зарегистрироваться")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)
                }
                
                
                Button("Уже есть аккаунт? Войти") {
                    appRootManager.authState = .login
                }
                .font(.callout)
                .foregroundColor(.purple)
                .padding(.top, 10)
                
                
                if let error = viewModel.errorMessage {
                    Text(error)
                        .foregroundColor(.red)
                        .multilineTextAlignment(.center)
                        .padding(.top)
                } else { EmptyView() }
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    RegisterView()
        .environmentObject(AppRootManager())
}
