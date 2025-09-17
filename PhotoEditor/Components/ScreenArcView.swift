//
//  ScreenArcView.swift
//  PhotoEditor
//
//  Created by Mariya on 14.09.2025.
//

import SwiftUI

struct ScreenArcView: View {
    var body: some View{
        ZStack {
            Path { path in
                let curveHeight: CGFloat =  150
                path.move(to: CGPoint(x: 0, y: 0))
                path.addLine(to: CGPoint(x: UIScreen.main.bounds.width, y: 0))
                path.addLine(to: CGPoint(x: UIScreen.main.bounds.width, y: 296))
                path.addQuadCurve(to: CGPoint(x: 0, y: 296), control: CGPoint(x: UIScreen.main.bounds.width/2, y: 296 - curveHeight))
                path.closeSubpath()
            }
            .fill(Color(#colorLiteral(red: 0.5568627715, green: 0.3529411852, blue: 0.9686274529, alpha: 1)))
            .ignoresSafeArea(.all)

            headerTitle
                .position(x: UIScreen.main.bounds.width / 2,
                          y: UIScreen.main.bounds.width / 5)
        }
    }
}

private extension ScreenArcView {
    private var headerTitle: some View {
        VStack(spacing: 20) {
            Text("Welcome to")
                .font(.system(size: 40, weight: .bold))
                .foregroundColor(.black)
            
            Text("PhotoEditor")
                .font(.system(size: 30, weight: .bold))
                .foregroundColor(.white)
          
        }
    }
}

#Preview {
    ScreenArcView()
}
