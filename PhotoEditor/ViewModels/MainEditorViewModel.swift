//
//  MainEditorViewModel.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation
import SwiftUI
import PencilKit
import CoreImage
import CoreImage.CIFilterBuiltins

class MainEditorViewModel: ObservableObject {
    
    @Published var image: UIImage? = nil
    @Published var scale: CGFloat = 1.0
    @Published var rotation: Angle = .zero
    @Published var showPhotoPicker = false
    @Published var showCamera = false
    @Published var textOverlays: [TextOverlayModel] = []
    @Published var canvasView = PKCanvasView()
    @Published var selectedTextOverlay: TextOverlayModel? = nil
    @Published var filteredImage: UIImage? = nil
    @Published var selectedFilter: ImageFilter? = nil
    var hasImage: Bool { image != nil }
    private let context = CIContext()
    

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
    
    func applyFilter(_ filter: ImageFilter) {
        guard let image = image else { return }
        selectedFilter = filter
        
        guard let ciFilter = filter.filter else {
            filteredImage = image
            return
        }
        
        let ciImage = CIImage(image: image)
        filter.filter?.setValue(ciImage, forKey: kCIInputImageKey)
        
        if let outputImage = filter.filter?.outputImage,
           let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
            filteredImage = UIImage(cgImage: cgImage)
        }
    }
}

