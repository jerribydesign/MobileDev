//
//  SpriteBackground.swift
//  UI and UX 2
//
//  Created by Jericho Sanchez on 9/14/25.
//

import SwiftUI

struct SpriteBackground: View {
    var body: some View {
        ZStack {
            LinearGradient(
                colors: [AppColors.background, AppColors.primary.opacity(0.02)],
                startPoint: .topLeading,
                endPoint: .bottomTrailing
            )
            
            GeometryReader { geometry in
                BlobShape()
                    .fill(LinearGradient(
                        colors: [AppColors.primary.opacity(0.1), AppColors.accent.opacity(0.05)],
                        startPoint: .topLeading,
                        endPoint: .bottomTrailing
                    ))
                    .frame(width: 200, height: 180)
                    .position(
                        x: geometry.size.width * 0.8,
                        y: geometry.size.height * 0.2
                    )
                    .rotationEffect(.degrees(15))
                
                BlobShape()
                    .fill(LinearGradient(
                        colors: [AppColors.accent.opacity(0.08), AppColors.primary.opacity(0.03)],
                        startPoint: .topTrailing,
                        endPoint: .bottomLeading
                    ))
                    .frame(width: 160, height: 140)
                    .position(
                        x: geometry.size.width * 0.2,
                        y: geometry.size.height * 0.85
                    )
                    .rotationEffect(.degrees(-20))
            }
        }
    }
}

struct BlobShape: Shape {
    func path(in rect: CGRect) -> Path {
        var path = Path()
        
        let width = rect.size.width
        let height = rect.size.height
        
        path.move(to: CGPoint(x: 0.3 * width, y: 0.1 * height))
        
        path.addCurve(
            to: CGPoint(x: 0.8 * width, y: 0.2 * height),
            control1: CGPoint(x: 0.6 * width, y: 0.05 * height),
            control2: CGPoint(x: 0.75 * width, y: 0.1 * height)
        )
        
        path.addCurve(
            to: CGPoint(x: 0.9 * width, y: 0.6 * height),
            control1: CGPoint(x: 0.95 * width, y: 0.35 * height),
            control2: CGPoint(x: 0.95 * width, y: 0.5 * height)
        )
        
        path.addCurve(
            to: CGPoint(x: 0.6 * width, y: 0.9 * height),
            control1: CGPoint(x: 0.8 * width, y: 0.8 * height),
            control2: CGPoint(x: 0.7 * width, y: 0.85 * height)
        )
        
        path.addCurve(
            to: CGPoint(x: 0.2 * width, y: 0.8 * height),
            control1: CGPoint(x: 0.4 * width, y: 0.95 * height),
            control2: CGPoint(x: 0.25 * width, y: 0.9 * height)
        )
        
        path.addCurve(
            to: CGPoint(x: 0.1 * width, y: 0.4 * height),
            control1: CGPoint(x: 0.05 * width, y: 0.65 * height),
            control2: CGPoint(x: 0.05 * width, y: 0.5 * height)
        )
        
        path.addCurve(
            to: CGPoint(x: 0.3 * width, y: 0.1 * height),
            control1: CGPoint(x: 0.15 * width, y: 0.25 * height),
            control2: CGPoint(x: 0.2 * width, y: 0.15 * height)
        )
        
        return path
    }
}

struct CustomTextFieldStyle: TextFieldStyle {
    func _body(configuration: TextField<Self._Label>) -> some View {
        configuration
            .padding(16)
            .background(
                RoundedRectangle(cornerRadius: 12)
                    .fill(.ultraThinMaterial)
                    .stroke(AppColors.primary.opacity(0.1), lineWidth: 1)
            )
    }
}
