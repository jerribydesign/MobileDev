//
//  ContentView.swift
//  ClickingGame
//
//  Created by Jericho Sanchez on 9/8/25.
//

import SwiftUI
import SpriteKit

class GameViewModel: ObservableObject {
    @Published var score: Int = 0
    @Published var timeRemaining: Int = 60
    @Published var isGameOver: Bool = false
    
    var gameScene: GameScene?
    
    func startNewGame() {
        score = 0
        timeRemaining = 60
        isGameOver = false
        gameScene?.startNewGame()
    }
    
    func updateScore(_ newScore: Int) {
        score = newScore
    }
    
    func updateTime(_ time: Int) {
        timeRemaining = time
        if time <= 0 {
            isGameOver = true
        }
    }
}

struct ContentView: View {
    @StateObject private var viewModel = GameViewModel()
    
    var body: some View {
        ZStack {
            // Game Scene
            SpriteView(scene: createGameScene())
                .ignoresSafeArea()
            
            // HUD Overlay
            VStack {
                HStack {
                    Text("Score: \(viewModel.score)")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Spacer()
                    
                    Text("Time: \(formatTime(viewModel.timeRemaining))")
                        .font(.title2)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                }
                .padding()
                .background(Color.black.opacity(0.3))
                
                Spacer()
            }
            
            // Game Over Overlay
            if viewModel.isGameOver {
                Color.black.opacity(0.7)
                    .ignoresSafeArea()
                
                VStack(spacing: 20) {
                    Text("Game Over!")
                        .font(.largeTitle)
                        .fontWeight(.bold)
                        .foregroundColor(.white)
                    
                    Text("Final Score: \(viewModel.score)")
                        .font(.title)
                        .foregroundColor(.white)
                    
                    Button("Play Again") {
                        viewModel.startNewGame()
                    }
                    .font(.title2)
                    .fontWeight(.semibold)
                    .foregroundColor(.white)
                    .padding(.horizontal, 30)
                    .padding(.vertical, 15)
                    .background(Color.blue)
                    .cornerRadius(25)
                }
            }
        }
    }
    
    private func createGameScene() -> GameScene {
        let scene = GameScene()
        scene.size = CGSize(width: UIScreen.main.bounds.width, height: UIScreen.main.bounds.height)
        scene.scaleMode = .aspectFill
        scene.viewModel = viewModel
        viewModel.gameScene = scene
        return scene
    }
    
    private func formatTime(_ seconds: Int) -> String {
        let minutes = seconds / 60
        let remainingSeconds = seconds % 60
        return String(format: "%02d:%02d", minutes, remainingSeconds)
    }
}

#Preview {
    ContentView()
    
}

