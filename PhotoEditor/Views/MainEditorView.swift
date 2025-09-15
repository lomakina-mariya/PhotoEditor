//
//  MainEditorView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI
struct MainEditorView: View {
    @StateObject private var viewModel = MainEditorViewModel()
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                // Отображение изображения
                if let image = viewModel.image {
                    Image(uiImage: image)
                        .resizable()
                        .scaledToFit()
                        .scaleEffect(viewModel.scale)
                        .rotationEffect(viewModel.rotation)
                        .gesture(
                            SimultaneousGesture(
                                MagnificationGesture()
                                    .onChanged { value in
                                        viewModel.updateScale(value)
                                    },
                                RotationGesture()
                                    .onChanged { angle in
                                        viewModel.updateRotation(angle)
                                    }
                            )
                        )
                        .padding()
                } else {
                    Text("Выберите изображение")
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
                // Кнопки управления
                HStack(spacing: 20) {
                    Button(action: { viewModel.showPhotoPicker = true }) {
                        Label("Галерея", systemImage: "photo")
                    }
                    
                    Button(action: { viewModel.showCamera = true }) {
                        Label("Камера", systemImage: "camera")
                    }
                    
                    if viewModel.hasImage {
                        Button(action: { viewModel.resetTransform() }) {
                            Label("Сброс", systemImage: "arrow.counterclockwise")
                        }
                    }
                }
                .font(.headline)
                .padding()
            }
            .navigationTitle("Редактор")
            .sheet(isPresented: $viewModel.showPhotoPicker) {
                PhotoPicker(image: $viewModel.image)
            }
            .sheet(isPresented: $viewModel.showCamera) {
                CameraPicker(image: $viewModel.image)
            }
        }
    }
}

#Preview {
    MainEditorView()
}
