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
                
                Section(header: Text("Поворот")) {
                    Slider(value: Binding(
                        get: { overlay.rotation.degrees },
                        set: { newValue in
                            overlay.rotation = .degrees(newValue)
                        }
                    ), in: -180...180, step: 1)
                    
                    Text("Угол: \(Int(overlay.rotation.degrees))°")
                }
                
                Section(header: Text("Шрифт")) {
                    Picker("Выберите шрифт", selection: Binding(
                        get: {
                            overlay.fontStyle
                        },
                        set: { newStyle in
                            overlay.fontStyle = newStyle
                            overlay.font = newStyle.toUIFont(size: overlay.font.pointSize)
                        }
                    )) {
                        ForEach(AppFont.allCases) { style in
                            Text(style.rawValue).tag(style)
                        }
                    }
                    .pickerStyle(.segmented)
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
