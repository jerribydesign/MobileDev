//
//  Models.swift
//  Patchd
//
//  Created by Jericho Sanchez on 10/7/25.
//

import Foundation
import SwiftUI

struct Point {
    let x: Double
    let y: Double
}

struct ImageSize: Codable {
    let width: Double
    let height: Double
}

struct ImagePosition: Codable {
    let x: Double
    let y: Double
}

struct CollageImage: Identifiable, Codable {
    let id: String
    let src: String
    let position: ImagePosition
    let size: ImageSize
    
    init(id: String, src: String, position: ImagePosition, size: ImageSize) {
        self.id = id
        self.src = src
        self.position = position
        self.size = size
    }
}

struct ViewfinderRect {
    let left: Double
    let top: Double
    let width: Double
    let height: Double
}
