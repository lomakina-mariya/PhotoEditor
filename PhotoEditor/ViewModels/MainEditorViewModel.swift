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
import Photos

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
        
        guard filter.filter != nil else {
            filteredImage = image
            return
        }
        
        let ciImage = CIImage(image: image.normalized())
        filter.filter?.setValue(ciImage, forKey: kCIInputImageKey)
        
        if let outputImage = filter.filter?.outputImage,
           let cgImage = context.createCGImage(outputImage, from: outputImage.extent) {
            filteredImage = UIImage(cgImage: cgImage)
        }
    }
    
    func generateThumbnail(for filter: ImageFilter, size: CGSize = CGSize(width: 60, height: 60)) -> UIImage? {
        guard let image = image else { return nil }
        let ciImage = CIImage(image: image.normalized())
        
        guard let ciFilter = filter.filter else {
            return image.resize(to: size)
        }
        
        ciFilter.setValue(ciImage, forKey: kCIInputImageKey)
        if let output = ciFilter.outputImage,
           let cgImage = context.createCGImage(output, from: output.extent) {
            let uiImage = UIImage(cgImage: cgImage)
            return uiImage.resize(to: size)
        }
        
        return nil
    }
    
    func saveToPhotos(_ image: UIImage, completion: ((Bool) -> Void)? = nil) {
        PHPhotoLibrary.requestAuthorization { status in
            guard status == .authorized else {
                DispatchQueue.main.async {
                    completion?(false)
                }
                return
            }
            PHPhotoLibrary.shared().performChanges({
                PHAssetChangeRequest.creationRequestForAsset(from: image)
            }) { success, error in
                DispatchQueue.main.async {
                    completion?(success)
                }
            }
        }
    }
}

