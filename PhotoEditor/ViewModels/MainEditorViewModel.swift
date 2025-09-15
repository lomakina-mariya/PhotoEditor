//
//  MainEditorViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation
import SwiftUI
import PencilKit

class MainEditorViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    @Published var scale: CGFloat = 1.0
    @Published var rotation: Angle = .zero
    @Published var showPhotoPicker = false
    @Published var showCamera = false
    @Published var textOverlays: [TextOverlayModel] = []
    @Published var canvasView = PKCanvasView()
    @Published var selectedTextOverlay: TextOverlayModel? = nil
    var hasImage: Bool { image != nil }
    

    func resetTransform() {
        scale = 1.0
        rotation = .zero
    }
    
    func updateScale(_ value: CGFloat) {
        scale = value
    }
    
    func updateRotation(_ angle: Angle) {
        rotation = angle
    }
}

