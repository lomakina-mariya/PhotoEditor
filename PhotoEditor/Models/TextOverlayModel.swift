//
//  EditableTextOverlay.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation
import SwiftUI

struct TextOverlayModel: Identifiable {
    let id = UUID()
    var text: String
    var position: CGPoint
    var font: UIFont
    var color: UIColor
    var rotation: Angle = .zero
    var fontStyle: AppFont = .system
}

