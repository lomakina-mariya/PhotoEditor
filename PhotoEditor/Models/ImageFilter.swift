//
//  ImageFilter.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation
import SwiftUI
import CoreImage
import CoreImage.CIFilterBuiltins

struct ImageFilter: Identifiable {
    let id = UUID()
    let name: String
    let filter: CIFilter?
    let displayName: String
    var thumbnail: UIImage? = nil
}


let availableFilters: [ImageFilter] = [
    ImageFilter(name: "None", filter: nil, displayName: "Нет"),
    ImageFilter(name: "Sepia", filter: CIFilter.sepiaTone(), displayName: "Сепия"),
    ImageFilter(name: "Mono", filter: CIFilter.photoEffectMono(), displayName: "Моно"),
    ImageFilter(name: "Chrome", filter: CIFilter.photoEffectChrome(), displayName: "Хром"),
    ImageFilter(name: "Noir", filter: CIFilter.photoEffectNoir(), displayName: "Нуар")
]
