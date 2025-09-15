//
//  EditTextView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI

struct EditTextView: View {
    @Binding var overlay: TextOverlayModel
    @Environment(\.dismiss) private var dismiss
    
    var body: some View {
        NavigationView {
            Form {
                Section(header: Text("Текст")) {
                    TextField("Введите текст", text: $overlay.text)
                }

                Section(header: Text("Размер")) {
                    Slider(value: Binding(
                        get: { overlay.font.pointSize },
                        set: { newValue in
                            overlay.font = UIFont.systemFont(ofSize: newValue)
                        }
                    ), in: 12...72, step: 1)
                    
                    Text("Размер: \(Int(overlay.font.pointSize))")
                }

                Section(header: Text("Цвет")) {
                    ColorPicker("Выберите цвет",
                                selection: Binding(
                                    get: { Color(overlay.color) },
                                    set: { newColor in
                                        overlay.color = UIColor(newColor)
                                    }
                                ))
                }
            }
            .navigationTitle("Редактирование")
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Отмена") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Готово") { dismiss() }
                }
            }
        }
    }
}
