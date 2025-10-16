//
//  Models.swift
//  Personal App Test
//
//  Created by Jericho Sanchez on 9/24/25.
//

import Foundation
import SwiftUI

// MARK: - Doodle Model
struct Doodle: Identifiable, Codable {
    let id = UUID()
    let date: Date
    let drawingData: Data
    let color: String
    
    init(date: Date = Date(), drawingData: Data, color: String = "blue") {
        self.date = date
        self.drawingData = drawingData
        self.color = color
    }
}

// MARK: - Drawing Path
struct DrawingPath: Identifiable, Codable {
    let id = UUID()
    var points: [CGPoint]
    var color: String
    
    init(points: [CGPoint] = [], color: String = "blue") {
        self.points = points
        self.color = color
    }
}

// MARK: - Doodle Store
class DoodleStore: ObservableObject {
    @Published var doodles: [Doodle] = []
    @Published var currentDrawing: [DrawingPath] = []
    
    private let userDefaults = UserDefaults.standard
    private let doodlesKey = "saved_doodles"
    
    init() {
        loadDoodles()
    }
    
    func addDoodle(_ doodle: Doodle) {
        doodles.append(doodle)
        saveDoodles()
    }
    
    func addDrawingPath(_ path: DrawingPath) {
        currentDrawing.append(path)
    }
    
    func clearCurrentDrawing() {
        currentDrawing.removeAll()
    }
    
    func saveCurrentDrawing() {
        guard !currentDrawing.isEmpty else { return }
        
        // Convert drawing paths to data
        let drawingData = try? JSONEncoder().encode(currentDrawing)
        guard let data = drawingData else { return }
        
        let doodle = Doodle(drawingData: data)
        addDoodle(doodle)
        clearCurrentDrawing()
    }
    
    func saveDoodles() {
        if let encoded = try? JSONEncoder().encode(doodles) {
            userDefaults.set(encoded, forKey: doodlesKey)
        }
    }
    
    private func loadDoodles() {
        if let data = userDefaults.data(forKey: doodlesKey),
           let decoded = try? JSONDecoder().decode([Doodle].self, from: data) {
            doodles = decoded
        }
    }
    
    var daysOfGrowth: Int {
        doodles.count
    }
    
    var currentYear: Int {
        Calendar.current.component(.year, from: Date())
    }
}
