//
//  LoginView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI
import GoogleSignIn

struct LoginView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @EnvironmentObject var alertManager: AlertManager
    @StateObject private var viewModel = LoginViewModel()
    
    @State private var validationEmailMessage: String?
    @State private var validationPasswordMessage: String?
    @State private var showReset = false
    
    var body: some View {
        ZStack {
            
            LinearGradient(
                colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                Spacer()
                
                Text("Добро пожаловать 👋")
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)
                    .padding(.bottom, 30)
                
                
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
                
                if viewModel.isLoading {
                    ProgressView()
                }
                
                if let validationPasswordMessage {
                    Text(validationPasswordMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                } else { EmptyView() }
                
                
                Button("Забыли пароль?") {
                    showReset = true
                }
                .font(.footnote)
                .foregroundColor(.blue)
                .frame(maxWidth: .infinity, alignment: .trailing)
                
                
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
                    
                    viewModel.login { success in
                        if success {
                            appRootManager.authState = .loggedIn
                        }
                    }
                } label: {
                    Text("Войти")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.blue)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)
                }
                
                
                Button {
                    guard let windowScene = UIApplication.shared.connectedScenes.first as? UIWindowScene,
                          let rootVC = windowScene.windows.first?.rootViewController else {
                        alertManager.show(title: "❌ Ошибка", message: "Не удалось найти presenting view controller")
                        return
                    }
                    
                    Task {
                        let success = await viewModel.signInWithGoogle(presentingVC: rootVC)
                        if success {
                            appRootManager.authState = .loggedIn
                        }
                    }
                } label: {
                    HStack {
                        Image(systemName: "globe")
                        Text("Войти через Google")
                    }
                    .frame(maxWidth: .infinity)
                    .padding()
                    .background(Color.blue)
                    .foregroundColor(.white)
                    .cornerRadius(12)
                }
                
                Button("Нет аккаунта? Зарегистрироваться") {
                    appRootManager.authState = .registration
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
            .onChange(of: viewModel.errorMessage) { error in
                if let error {
                    alertManager.show(title: " ❌ Ошибка", message: error)
                    viewModel.errorMessage = nil
                }
            }
        }
        .sheet(isPresented: $showReset) {
            PasswordResetView()
        }
    }
}


#Preview {
    LoginView()
        .environmentObject(AppRootManager())
}
