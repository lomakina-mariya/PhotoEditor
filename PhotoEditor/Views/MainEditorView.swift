//
//  MainEditorView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI
struct MainEditorView: View {
    @StateObject private var viewModel = MainEditorViewModel()
    private let minScale: CGFloat = 0.5
    private let maxScale: CGFloat = 3.0
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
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
                                        let newScale = viewModel.scale * value
                                        viewModel.scale = min(max(newScale, minScale), maxScale)
                                    },
                                RotationGesture()
                                    .onChanged { angle in
                                        viewModel.updateRotation(angle)
                                    }
                            )
                        )
                        .padding()
                        .animation(.spring(), value: viewModel.scale)
                        .animation(.spring(), value: viewModel.rotation)
                } else {
                    Text("Выберите изображение")
                        .foregroundColor(.secondary)
                }
                
                Spacer()
                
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
