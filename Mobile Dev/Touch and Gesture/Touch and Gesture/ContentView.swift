//
//  ContentView.swift
//  Touch and Gesture
//
//  Created by Jericho Sanchez on 9/20/25.
//
import SwiftUI
import SpriteKit

struct ContentView: View {
    @State private var score = 0

    private let scene: GameScene = {
        let s = GameScene(size: UIScreen.main.bounds.size)
        s.scaleMode = .resizeFill
        return s
    }()

    var body: some View {
        ZStack {
            SpriteView(scene: scene, preferredFramesPerSecond: 60, options: [.ignoresSiblingOrder])
                .ignoresSafeArea()
                .onAppear {
                    scene.onScore = { delta in score += delta }
                }

            // HUD
            VStack {
                HStack {
                    Text("🐱 Yarn Ninja")
                        .font(.headline)
                        .padding(8)
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                    Spacer()
                    Text("Score: \(score)")
                        .font(.headline)
                        .monospacedDigit()
                        .padding(8)
                        .background(.ultraThinMaterial)
                        .clipShape(RoundedRectangle(cornerRadius: 10))
                }
                .padding()
                Spacer()
            }
        }
    }
}
