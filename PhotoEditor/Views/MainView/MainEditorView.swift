//
//  MainEditorView.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import SwiftUI
import PencilKit
import FirebaseAuth

struct MainEditorView: View {
    @EnvironmentObject var appRootManager: AppRootManager
    @StateObject private var viewModel = MainEditorViewModel()
    @StateObject private var alertManager = AlertManager()
    private let minScale: CGFloat = 0.5
    private let maxScale: CGFloat = 3.0
    
    @State private var newText: String = ""
    @State private var showAddTextSheet: Bool = false
    @State private var filters: [ImageFilter] = availableFilters
    @State private var showShareSheet = false
    
    var body: some View {
        NavigationView {
            ZStack {
                LinearGradient(
                    colors: [.blue.opacity(0.3), .purple.opacity(0.3)],
                    startPoint: .topLeading,
                    endPoint: .bottomTrailing
                )
                .ignoresSafeArea()
                
                VStack {
                    HStack {
                        Spacer()
                        Button(action: {
                            do {
                                try AuthService.shared.signOut()
                                appRootManager.authState = .login
                            } catch {
                                alertManager.show(title: "❌ Ошибка", message: error.localizedDescription)
                            }
                        }) {
                            Text("Выйти")
                                .foregroundColor(.red)
                                .padding(8)
                                .background(Color.white.opacity(0.8))
                                .cornerRadius(8)
                        }
                        .padding()
                    }
                    
                    Spacer()
                    
                    ZStack {
                        if let filtered = viewModel.filteredImage {
                            Image(uiImage: filtered)
                                .resizable()
                                .scaledToFit()
                                .padding(20)
                                .cornerRadius(10)
                        } else if let image = viewModel.image {
                            Image(uiImage: image)
                                .resizable()
                                .scaledToFit()
                                .padding(20)
                                .cornerRadius(20)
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
                    
                    HStack(spacing: 40) {
                        Button(action: { viewModel.showPhotoPicker = true }) {
                            Image(systemName: "photo")
                                .font(.system(size: 40))
                            Text("Галерея")
                                .font(.headline)
                                .bold()
                        }
                        .foregroundColor(.black)
                        .padding()
                        
                        Button(action: { viewModel.showCamera = true }) {
                            Image(systemName: "camera")
                                .font(.system(size: 40))
                            Text("Камера")
                                .font(.headline)
                                .bold()
                        }
                        .foregroundColor(.black)
                        .padding()
                    }
                    
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 20) {
                            ForEach(filters.indices, id: \.self) { index in
                                let filter = filters[index]
                                let thumbnail = filter.thumbnail ?? viewModel.generateThumbnail(for: filter)
                                Button(action: {
                                    viewModel.applyFilter(filter)
                                }) {
                                    VStack {
                                        if let thumb = thumbnail {
                                            Image(uiImage: thumb)
                                                .resizable()
                                                .frame(width: 60, height: 60)
                                                .cornerRadius(8)
                                                .overlay(
                                                    RoundedRectangle(cornerRadius: 8)
                                                        .stroke(viewModel.selectedFilter?.id == filter.id ? Color.blue : Color.clear, lineWidth: 2)
                                                )
                                        }
                                        Text(filter.displayName)
                                            .font(.headline)
                                    }
                                }
                            }
                        }
                        .padding(20)
                        .padding(.horizontal)
                    }
                    .onChange(of: viewModel.image) { newImage in
                        DispatchQueue.global(qos: .userInitiated).async {
                            var newFilters = availableFilters
                            for i in newFilters.indices {
                                newFilters[i].thumbnail = viewModel.generateThumbnail(for: newFilters[i])
                            }
                            DispatchQueue.main.async {
                                self.filters = newFilters
                                viewModel.filteredImage = newImage
                                viewModel.selectedFilter = filters.first
                            }
                        }
                    }
                    
                    Spacer()
                    
                    HStack(spacing: 15) {
                        Button(action: { showAddTextSheet = true }) {
                            Label("Добавить текст", systemImage: "pencil.tip")
                        }
                        .foregroundColor(.black)
                        
                        if viewModel.hasImage {
                            Button(action: {
                                viewModel.resetTransform()
                                viewModel.canvasView.drawing = PKDrawing()
                                viewModel.textOverlays.removeAll()
                                viewModel.filteredImage = viewModel.image
                                viewModel.selectedFilter = filters.first
                            }) {
                                Label("Сброс", systemImage: "arrow.counterclockwise")
                            }
                        }
                    }
                    .font(.headline)
                    .padding()
                    
                    HStack(spacing: 20) {
                        Button(action: {
                            guard let imageToSave = viewModel.filteredImage ?? viewModel.image else { return }
                            viewModel.saveToPhotos(imageToSave) { success in
                                DispatchQueue.main.async {
                                    if success {
                                        alertManager.show(title: "Готово", message: "Фото сохранено в фотопоток")
                                    } else {
                                        alertManager.show(title: "❌ Ошибка", message: "Не удалось сохранить фото")
                                    }
                                }
                            }
                        }) {
                            Label("Сохранить", systemImage: "square.and.arrow.down")
                                .font(.headline)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        
                        Button(action: {
                            showShareSheet = true
                        }) {
                            Label("Поделиться", systemImage: "square.and.arrow.up")
                                .font(.headline)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .sheet(isPresented: $showShareSheet) {
                            if let filtered = viewModel.filteredImage {
                                ShareSheet(items: [filtered])
                            } else if let image = viewModel.image {
                                ShareSheet(items: [image])
                            }
                        }
                    }
                }
                .navigationTitle("Редактор🖌")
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
                                                  y: UIScreen.main.bounds.height / 5),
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
        .globalAlert(manager: alertManager)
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
