//
//  PastedImageView.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import SwiftUI

struct PastedImageView: View {
    let image: CollageImage
    
    var body: some View {
        // Handle base64 images (from camera capture)
        if image.src.hasPrefix("data:image") || image.src.hasPrefix("/9j/") {
            // Base64 image data
            if let data = Data(base64Encoded: image.src.replacingOccurrences(of: "data:image/jpeg;base64,", with: "")),
               let uiImage = UIImage(data: data) {
                Image(uiImage: uiImage)
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: image.size.width, height: image.size.height)
                    .clipped()
                    .position(x: image.position.x, y: image.position.y)
            } else {
                // Fallback placeholder
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: image.size.width, height: image.size.height)
                    .position(x: image.position.x, y: image.position.y)
                    .overlay(
                        Image(systemName: "photo")
                            .foregroundColor(.gray)
                    )
            }
        } else {
            // URL-based image
            AsyncImage(url: URL(string: image.src)) { loadedImage in
                loadedImage
                    .resizable()
                    .aspectRatio(contentMode: .fill)
                    .frame(width: image.size.width, height: image.size.height)
                    .clipped()
            } placeholder: {
                Rectangle()
                    .fill(Color.gray.opacity(0.3))
                    .frame(width: image.size.width, height: image.size.height)
                    .overlay(
                        ProgressView()
                            .scaleEffect(0.8)
                    )
            }
            .position(x: image.position.x, y: image.position.y)
        }
    }
}
