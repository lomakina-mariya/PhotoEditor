//
//  MainEditorView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI
import PencilKit

struct MainEditorView: View {
    @StateObject private var viewModel = MainEditorViewModel()
    private let minScale: CGFloat = 0.5
    private let maxScale: CGFloat = 3.0
    
    @State private var newText: String = ""
    @State private var showAddTextSheet: Bool = false
    
    var body: some View {
        NavigationView {
            VStack {
                Spacer()
                
                ZStack {
                    if let filtered = viewModel.filteredImage {
                        Image(uiImage: filtered)
                            .resizable()
                            .scaledToFit()
                    } else if let image = viewModel.image {
                        Image(uiImage: image)
                            .resizable()
                            .scaledToFit()
                    } else {
                        Text("Выберите изображение")
                            .foregroundColor(.secondary)
                    }
                    
                    DrawingCanvas(canvasView: $viewModel.canvasView)
                        .allowsHitTesting(true)
                    
                    ForEach(viewModel.textOverlays.indices, id: \.self) { index in
                        let overlayBinding = $viewModel.textOverlays[index]
                        let overlay = overlayBinding.wrappedValue
                        
                        Text(overlay.text)
                            .font(.custom(overlay.font.fontName,
                                          size: overlay.font.pointSize))
                            .foregroundColor(Color(overlay.color))
                            .position(overlay.position)
                            .rotationEffect(overlay.rotation)
                            .gesture(
                                DragGesture()
                                    .onChanged { value in
                                        overlayBinding.wrappedValue.position = value.location
                                    }
                            )
                            .simultaneousGesture(           
                                RotationGesture()
                                    .onChanged { angle in
                                        overlayBinding.wrappedValue.rotation = angle
                                    }
                            )
                            .onTapGesture {
                                viewModel.selectedTextOverlay = overlay
                            }
                    }
                }
                .gesture(
                    SimultaneousGesture(
                        MagnificationGesture()
                            .onChanged { value in
                                let newScale = viewModel.scale * value
                                viewModel.scale = min(max(newScale, minScale), maxScale)
                            },
                        RotationGesture()
                            .onChanged { angle in
                                viewModel.rotation = angle
                            }
                    )
                )
                .scaleEffect(viewModel.scale)
                .rotationEffect(viewModel.rotation)
                .animation(.spring(), value: viewModel.scale)
                .animation(.spring(), value: viewModel.rotation)
                .frame(maxWidth: .infinity, maxHeight: .infinity)
                
                ScrollView(.horizontal, showsIndicators: false) {
                    HStack(spacing: 10) {
                        ForEach(availableFilters) { filter in
                            Button(action: {
                                viewModel.selectedFilter = filter
                                viewModel.applyFilter(filter)
                            }) {
                                Text(filter.displayName)
                                    .padding(8)
                                    .background(viewModel.selectedFilter?.id == filter.id ? Color.blue.opacity(0.3) : Color.gray.opacity(0.1))
                                    .cornerRadius(8)
                            }
                        }
                    }
                    .padding(.horizontal)
                }
                
                Spacer()
                
                HStack(spacing: 15) {
                    Button(action: { viewModel.showPhotoPicker = true }) {
                        Label("Галерея", systemImage: "photo")
                    }
                    
                    Button(action: { viewModel.showCamera = true }) {
                        Label("Камера", systemImage: "camera")
                    }
                }
                
                HStack(spacing: 15) {
                    Button(action: { showAddTextSheet = true }) {
                        Label("Добавить текст", systemImage: "pencil.tip")
                    }
                    
                    if viewModel.hasImage {
                        Button(action: {
                            viewModel.resetTransform()
                            viewModel.canvasView.drawing = PKDrawing()
                            viewModel.textOverlays.removeAll()
                            viewModel.filteredImage = viewModel.image
                            viewModel.selectedFilter = availableFilters.first
                        }) {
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
            .sheet(isPresented: $showAddTextSheet) {
                AddTextView(text: $newText) { addedText in
                    if let _ = viewModel.image {
                        let overlay = TextOverlayModel(
                            text: addedText,
                            position: CGPoint(x: UIScreen.main.bounds.width / 2,
                                              y: UIScreen.main.bounds.height / 3),
                            font: UIFont.systemFont(ofSize: 24),
                            color: .black
                        )
                        viewModel.textOverlays.append(overlay)
                    }
                }
            }
            .sheet(item: $viewModel.selectedTextOverlay) { overlay in
                EditTextView(overlay: binding(for: overlay))
            }
        }
    }
    
    private func binding(for overlay: TextOverlayModel) -> Binding<TextOverlayModel> {
        guard let index = viewModel.textOverlays.firstIndex(where: { $0.id == overlay.id }) else {
            fatalError("Overlay not found")
        }
        return $viewModel.textOverlays[index]
    }
}

#Preview {
    MainEditorView()
}
