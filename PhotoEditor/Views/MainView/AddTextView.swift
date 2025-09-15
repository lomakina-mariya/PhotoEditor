//
//  AddTextView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI

struct AddTextView: View {
    @Binding var text: String
    var onAdd: (String) -> Void
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            VStack(spacing: 20) {
                Text("Введите текст")
                    .font(.headline)
                
                TextField("Новый текст", text: $text)
                    .textFieldStyle(RoundedBorderTextFieldStyle())
                    .padding()
                
                Spacer()
            }
            .padding()
            .navigationTitle("Добавить текст")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") {
                        text = ""
                        dismiss()
                    }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Добавить") {
                        if !text.isEmpty {
                            onAdd(text)
                        }
                        text = ""
                        dismiss()
                    }
                }
            }
        }
    }
}

#Preview {
    //AddTextView(text: .constant("Текст"), onAdd: ("ggg") -> Void))
}
