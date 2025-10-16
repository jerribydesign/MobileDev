//
//  DrawingView.swift
//  Personal App Test
//
//  Created by Jericho Sanchez on 9/24/25.
//

import SwiftUI

struct DrawingView: View {
    @ObservedObject var doodleStore: DoodleStore
    @State private var currentPath = DrawingPath()
    @State private var isDrawing = false
    
    var body: some View {
        VStack(spacing: 20) {
            // Header
            HStack {
                Text("Today's Doodle")
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.primary)
                
                Spacer()
                
                Button("Clear") {
                    doodleStore.clearCurrentDrawing()
                }
                .foregroundColor(.red)
            }
            .padding(.horizontal)
            
            // Drawing Canvas
            ZStack {
                RoundedRectangle(cornerRadius: 16)
                    .fill(Color(.systemGray6))
                    .overlay(
                        RoundedRectangle(cornerRadius: 16)
                            .stroke(Color(.systemGray4), lineWidth: 1)
                    )
                
                Canvas { context, size in
                    // Draw all completed paths
                    for path in doodleStore.currentDrawing {
                        var drawingPath = Path()
                        if let firstPoint = path.points.first {
                            drawingPath.move(to: firstPoint)
                            for point in path.points.dropFirst() {
                                drawingPath.addLine(to: point)
                            }
                        }
                        
                        context.stroke(
                            drawingPath,
                            with: .color(Color(path.color)),
                            lineWidth: 2
                        )
                    }
                    
                    // Draw current path
                    if !currentPath.points.isEmpty {
                        var drawingPath = Path()
                        if let firstPoint = currentPath.points.first {
                            drawingPath.move(to: firstPoint)
                            for point in currentPath.points.dropFirst() {
                                drawingPath.addLine(to: point)
                            }
                        }
                        
                        context.stroke(
                            drawingPath,
                            with: .color(Color(currentPath.color)),
                            lineWidth: 2
                        )
                    }
                }
                .gesture(
                    DragGesture(minimumDistance: 0)
                        .onChanged { value in
                            if !isDrawing {
                                isDrawing = true
                                currentPath = DrawingPath()
                            }
                            currentPath.points.append(value.location)
                        }
                        .onEnded { _ in
                            isDrawing = false
                            doodleStore.addDrawingPath(currentPath)
                            currentPath = DrawingPath()
                        }
                )
            }
            .frame(height: 300)
            .padding(.horizontal)
            
            // Instructions
            Text("Draw something that represents your day")
                .font(.caption)
                .foregroundColor(.secondary)
                .multilineTextAlignment(.center)
                .padding(.horizontal)
            
            // Save Button
            Button(action: {
                doodleStore.saveCurrentDrawing()
            }) {
                HStack {
                    Image(systemName: "checkmark.circle.fill")
                    Text("Save Today's Doodle")
                }
                .font(.headline)
                .foregroundColor(.white)
                .frame(maxWidth: .infinity)
                .padding()
                .background(Color.blue)
                .cornerRadius(12)
            }
            .padding(.horizontal)
            .disabled(doodleStore.currentDrawing.isEmpty)
            .opacity(doodleStore.currentDrawing.isEmpty ? 0.6 : 1.0)
            
            Spacer()
        }
        .navigationTitle("Daily Doodle")
        .navigationBarTitleDisplayMode(.inline)
    }
}

