//
//  AppFont.swift
//  PhotoEditor
//
//  Created by Mariya on 15.09.2025.
//

import Foundation
import SwiftUI

enum AppFont: String, CaseIterable, Identifiable {
    case system = "System"
    case italic = "Italic"
    case chalkboard = "Chalkboard"
    case markerFelt = "Marker Felt"
    
    var id: String { rawValue }
    
    func toUIFont(size: CGFloat) -> UIFont {
        switch self {
        case .system:
            return UIFont.systemFont(ofSize: size)
        case .italic:
            return UIFont.italicSystemFont(ofSize: size)
        case .chalkboard:
            return UIFont(name: "ChalkboardSE-Regular", size: size) ?? UIFont.systemFont(ofSize: size)
        case .markerFelt:
            return UIFont(name: "MarkerFelt-Wide", size: size) ?? UIFont.systemFont(ofSize: size)
        }
    }
}
