//
//  RectangleButtonView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

import SwiftUI

struct RectangleButtonView: View {
    let title: String
    let backgroundColor: Color = Color(#colorLiteral(red: 0.3647058904, green: 0.06666667014, blue: 0.9686274529, alpha: 1))
    let fontColor: Color = .white
    let action: () -> Void
    
    var body: some View {
        
        Button{
            action()
        } label: {
            Text(title)
                .font(.system(size: 20, weight: .bold))
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .frame(height: 48)
                .background(RoundedRectangle(cornerRadius: 12).fill(backgroundColor))
                .contentShape(RoundedRectangle(cornerRadius: 12))
        }
    }
    
}

#Preview {
    RectangleButtonView(title: "Tap", action: {})
}
