//
//  CustomTextField.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

struct CustomTextField: View {
    let title: String?
    let placeholder: String?
    let isDisabled: Bool
    
    @Binding var text: String
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            Text(title ?? "")
                .font(.system(size: 16, weight: .semibold))
                .foregroundColor(Color (#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 1)))
            
            TextField(placeholder ?? "", text: $text)
                .disabled(isDisabled)
                .frame(maxWidth: .infinity, minHeight: 42)
                .padding(.leading)
                .font(.system(size: 14, weight: .regular))
                .foregroundStyle(isDisabled ? Color(#colorLiteral(red: 0.501960814, green: 0.501960814, blue: 0.501960814, alpha: 1)): Color (#colorLiteral(red: 0, green: 0, blue: 0, alpha: 1)))
                .cornerRadius(12)
                .overlay {
                    RoundedRectangle(cornerRadius: 12)
                        .stroke(
                            isDisabled ? .gray : Color (#colorLiteral(red: 0.2196078449, green: 0.007843137719, blue: 0.8549019694, alpha: 1)),
                            lineWidth: 1.5
                        )
                }
        }
    }
}

#Preview {
    VStack(spacing: 20) {
        CustomTextField(
            title: "login",
            placeholder: "test@gmail.com",
            isDisabled: false,
            text: .constant("test@gmail.com"))
        
        CustomTextField(
            title: "login",
            placeholder: "test@gmail.com",
            isDisabled: true,
            text: .constant("test@gmail.com"))
    }
}
