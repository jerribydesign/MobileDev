//
//  MenuBarView.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import SwiftUI

struct MenuBarView: View {
    let onUndo: () -> Void
    let onRestart: () -> Void
    let onShare: () -> Void
    let onDownload: () -> Void
    let onFlipCamera: () -> Void
    let onClearCanvas: () -> Void
    
    var body: some View {
        HStack(spacing: 16) {
            // Undo button
            Button(action: onUndo) {
                Image(systemName: "arrow.uturn.backward")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Color.black.opacity(0.8))
                    .clipShape(Circle())
            }
            
            // Clear/Reset button
            Button(action: onClearCanvas) {
                Image(systemName: "trash")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Color.black.opacity(0.8))
                    .clipShape(Circle())
            }
            
            // Camera flip button
            Button(action: onFlipCamera) {
                Image(systemName: "camera.rotate")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Color.black.opacity(0.8))
                    .clipShape(Circle())
            }
            
            // Download button
            Button(action: onDownload) {
                Image(systemName: "arrow.down.circle")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Color.black.opacity(0.8))
                    .clipShape(Circle())
            }
            
            // Share button
            Button(action: onShare) {
                Image(systemName: "square.and.arrow.up")
                    .font(.title2)
                    .foregroundColor(.white)
                    .padding(12)
                    .background(Color.blue.opacity(0.8))
                    .clipShape(Circle())
            }
        }
        .padding(.horizontal, 20)
        .padding(.bottom, 50)
    }
}
