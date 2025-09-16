//
//  PasswordResetView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI

struct PasswordResetView: View {
    @Environment(\.dismiss) private var dismiss
    @EnvironmentObject var alertManager: AlertManager
    @StateObject private var viewModel = PasswordResetViewModel()
    
    @State private var validationEmailMessage: String?
    
    var body: some View {
        ZStack {
            
            LinearGradient(
                colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            .ignoresSafeArea()
            
            VStack(spacing: 20) {
                
                Text("Восстановление пароля 🔑")
                    .multilineTextAlignment(.center)
                    .font(.largeTitle.bold())
                    .foregroundColor(.primary)
                    .padding(.bottom, 30)
                    .padding(.top, 100)
                
                
                TextField("Введите ваш email", text: $viewModel.email)
                    .textContentType(.emailAddress)
                    .keyboardType(.emailAddress)
                    .autocapitalization(.none)
                    .padding()
                    .background(Color(.systemBackground).opacity(0.9))
                    .cornerRadius(12)
                    .shadow(radius: 2)
                
                if let validationEmailMessage {
                    Text(validationEmailMessage)
                        .foregroundColor(.red)
                        .font(.caption)
                        .frame(maxWidth: .infinity, alignment: .leading)
                }
                
                if viewModel.isLoading {
                    ProgressView()
                }
                
                
                Button {
                    validationEmailMessage = nil
                    
                    if !ValidationUtils.isValidEmail(viewModel.email) {
                        validationEmailMessage = "Введите корректный email"
                        return
                    }
                    
                    viewModel.sendReset { success, error in
                        if let error {
                            alertManager.show(title: "❌ Ошибка", message: error)
                        } else if success {
                            alertManager.show(title: "📧 Письмо отправлено", message: "Проверьте вашу почту для восстановления пароля")
                            dismiss()
                        }
                    }
                } label: {
                    Text("Отправить письмо")
                        .frame(maxWidth: .infinity)
                        .padding()
                        .background(Color.green)
                        .foregroundColor(.white)
                        .cornerRadius(12)
                        .shadow(radius: 2)
                }
                
                
                Button("Назад") {
                    dismiss()
                }
                .font(.callout)
                .foregroundColor(.purple)
                .padding(.top, 10)
                
                Spacer()
            }
            .padding()
        }
    }
}

#Preview {
    PasswordResetView()
        .environmentObject(AlertManager())
}

#Preview {
    PasswordResetView()
}
