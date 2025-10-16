//
//  MuralView.swift
//  Personal App Test
//
//  Created by Jericho Sanchez on 9/24/25.
//

import SwiftUI

struct MuralView: View {
    @ObservedObject var doodleStore: DoodleStore
    @State private var isEditing = false
    
    var body: some View {
        VStack(spacing: 0) {
            // Header with Edit/Done buttons
            HStack {
                Button(isEditing ? "Done" : "Edit") {
                    isEditing.toggle()
                }
                .foregroundColor(.primary)
                
                Spacer()
                
                if isEditing {
                    Button("Clear All") {
                        doodleStore.doodles.removeAll()
                        doodleStore.saveDoodles()
                    }
                    .foregroundColor(.red)
                }
            }
            .padding(.horizontal)
            .padding(.top)
            
            // Main Mural Card
            ZStack {
                RoundedRectangle(cornerRadius: 20)
                    .fill(Color(.systemGray5))
                    .overlay(
                        RoundedRectangle(cornerRadius: 20)
                            .stroke(Color(.systemGray4), lineWidth: 1)
                    )
                
                VStack {
                    // Doodles Grid
                    if doodleStore.doodles.isEmpty {
                        VStack(spacing: 16) {
                            Image(systemName: "pencil.circle")
                                .font(.system(size: 50))
                                .foregroundColor(.secondary)
                            
                            Text("Start your journey")
                                .font(.headline)
                                .foregroundColor(.secondary)
                            
                            Text("Draw your first doodle to begin your daily art practice")
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .multilineTextAlignment(.center)
                                .padding(.horizontal)
                        }
                        .frame(maxWidth: .infinity, maxHeight: .infinity)
                    } else {
                        ScrollView {
                            LazyVGrid(columns: Array(repeating: GridItem(.flexible(), spacing: 8), count: 8), spacing: 8) {
                                ForEach(doodleStore.doodles) { doodle in
                                    DoodleThumbnail(doodle: doodle, isEditing: isEditing) {
                                        if isEditing {
                                            doodleStore.doodles.removeAll { $0.id == doodle.id }
                                            doodleStore.saveDoodles()
                                        }
                                    }
                                }
                            }
                            .padding()
                        }
                    }
                    
                    // Bottom info
                    if !doodleStore.doodles.isEmpty {
                        HStack {
                            Text("\(doodleStore.currentYear)")
                                .font(.headline)
                                .foregroundColor(.blue)
                            
                            Spacer()
                            
                            Text("\(doodleStore.daysOfGrowth) days of growth")
                                .font(.subheadline)
                                .foregroundColor(.blue)
                        }
                        .padding(.horizontal)
                        .padding(.bottom)
                    }
                }
            }
            .padding(.horizontal)
            .frame(height: 400)
            
            // Year label
            if !doodleStore.doodles.isEmpty {
                Text("one year")
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .padding(.top, 8)
            }
            
            Spacer()
        }
        .navigationTitle("Your Mural")
        .navigationBarTitleDisplayMode(.inline)
    }
}

struct DoodleThumbnail: View {
    let doodle: Doodle
    let isEditing: Bool
    let onDelete: () -> Void
    
    var body: some View {
        ZStack {
            RoundedRectangle(cornerRadius: 8)
                .fill(Color.white)
                .frame(width: 40, height: 40)
                .overlay(
                    RoundedRectangle(cornerRadius: 8)
                        .stroke(Color(.systemGray4), lineWidth: 1)
                )
            
            // Render the doodle
            if let drawingPaths = try? JSONDecoder().decode([DrawingPath].self, from: doodle.drawingData) {
                Canvas { context, size in
                    for path in drawingPaths {
                        var drawingPath = Path()
                        if let firstPoint = path.points.first {
                            drawingPath.move(to: CGPoint(x: firstPoint.x * 0.8 + 4, y: firstPoint.y * 0.8 + 4))
                            for point in path.points.dropFirst() {
                                drawingPath.addLine(to: CGPoint(x: point.x * 0.8 + 4, y: point.y * 0.8 + 4))
                            }
                        }
                        
                        context.stroke(
                            drawingPath,
                            with: .color(Color(path.color)),
                            lineWidth: 1
                        )
                    }
                }
                .frame(width: 40, height: 40)
            }
            
            // Delete button when editing
            if isEditing {
                VStack {
                    HStack {
                        Button(action: onDelete) {
                            Image(systemName: "minus.circle.fill")
                                .foregroundColor(.red)
                                .background(Color.white, in: Circle())
                        }
                        Spacer()
                    }
                    Spacer()
                }
                .padding(2)
            }
        }
    }
}

