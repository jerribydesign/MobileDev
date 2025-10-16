//
//  GameScene.swift
//  ClickingGame
//
//  Created by Jericho Sanchez on 9/8/25.
//


import SpriteKit
import GameplayKit

class GameScene: SKScene, SKPhysicsContactDelegate {
    
    // Game objects
    private var catcher: SKShapeNode!
    private var score = 0
    private var timeRemaining = 60
    private var gameTimer: Timer?
    private var hotdogTimer: Timer?
    private var blackHoleTimer: Timer?
    
    // Physics categories
    private let hotdogCategory: UInt32 = 0x1 << 0
    private let catcherCategory: UInt32 = 0x1 << 1
    
    // Reference to view model
    weak var viewModel: GameViewModel?
    
    override func didMove(to view: SKView) {
        setupScene()
        setupCatcher()
        startGame()
    }
    
    private func setupScene() {
        backgroundColor = SKColor.systemBlue
        physicsWorld.contactDelegate = self
        physicsWorld.gravity = CGVector(dx: 0, dy: -40)
    }
    
    private func setupCatcher() {
        let catcherWidth: CGFloat = 80
        let catcherHeight: CGFloat = 20
        
        catcher = SKShapeNode(rectOf: CGSize(width: catcherWidth, height: catcherHeight))
        catcher.fillColor = .orange
        catcher.strokeColor = .black
        catcher.lineWidth = 2
        catcher.position = CGPoint(x: size.width / 2, y: 100)
        catcher.name = "catcher"
        
        // Physics body for collision detection
        catcher.physicsBody = SKPhysicsBody(rectangleOf: CGSize(width: catcherWidth, height: catcherHeight))
        catcher.physicsBody?.isDynamic = false
        catcher.physicsBody?.categoryBitMask = catcherCategory
        catcher.physicsBody?.contactTestBitMask = hotdogCategory
        
        addChild(catcher)
    }
    
    private func startGame() {
        score = 0
        timeRemaining = 60
        updateViewModel()
        
        // Start game timer (1 second intervals)
        gameTimer = Timer.scheduledTimer(withTimeInterval: 1.0, repeats: true) { _ in
            self.timeRemaining -= 1
            self.updateViewModel()
            
            if self.timeRemaining <= 0 {
                self.endGame()
            }
        }
        
        // Start hotdog spawning (every 0.7 seconds)
        hotdogTimer = Timer.scheduledTimer(withTimeInterval: 0.7, repeats: true) { _ in
            self.spawnHotdog()
        }
        
        // Start black hole spawning (every 2.5 seconds)
        blackHoleTimer = Timer.scheduledTimer(withTimeInterval: 2.5, repeats: true) { _ in
            self.spawnBlackHole()
        }
    }
    
    func startNewGame() {
        // Clear all existing nodes except catcher
        removeAllChildren()
        setupCatcher()
        
        // Stop existing timers
        gameTimer?.invalidate()
        hotdogTimer?.invalidate()
        blackHoleTimer?.invalidate()
        
        // Start new game
        startGame()
    }
    
    private func spawnHotdog() {
        let hotdog = SKLabelNode(text: "🌭")
        hotdog.fontSize = 40
        hotdog.position = CGPoint(
            x: CGFloat.random(in: 50...(size.width - 50)),
            y: size.height + 50
        )
        hotdog.name = "hotdog"
        
        // Physics body
        hotdog.physicsBody = SKPhysicsBody(circleOfRadius: 20)
        hotdog.physicsBody?.categoryBitMask = hotdogCategory
        hotdog.physicsBody?.contactTestBitMask = catcherCategory
        hotdog.physicsBody?.collisionBitMask = 0
        
        addChild(hotdog)
        
        // Remove hotdog if it falls off screen
        let removeAction = SKAction.sequence([
            SKAction.wait(forDuration: 5.0),
            SKAction.removeFromParent()
        ])
        hotdog.run(removeAction)
    }
    
    private func spawnBlackHole() {
        let blackHole = SKShapeNode(circleOfRadius: 25)
        blackHole.fillColor = .black
        blackHole.strokeColor = .white
        blackHole.lineWidth = 2
        blackHole.position = CGPoint(
            x: CGFloat.random(in: 50...(size.width - 50)),
            y: CGFloat.random(in: 200...(size.height - 200))
        )
        blackHole.name = "blackHole"
        
        addChild(blackHole)
        
        // Auto-remove after 1.5 seconds
        let removeAction = SKAction.sequence([
            SKAction.wait(forDuration: 1.5),
            SKAction.removeFromParent()
        ])
        blackHole.run(removeAction)
    }
    
    private func updateViewModel() {
        DispatchQueue.main.async {
            self.viewModel?.updateScore(self.score)
            self.viewModel?.updateTime(self.timeRemaining)
        }
    }
    
    private func endGame() {
        gameTimer?.invalidate()
        hotdogTimer?.invalidate()
        blackHoleTimer?.invalidate()
    }
    
    // MARK: - Touch Handling
    
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        // Check for black hole tap
        let tappedNodes = nodes(at: location)
        for node in tappedNodes {
            if node.name == "blackHole" {
                score += 1
                updateViewModel()
                node.removeFromParent()
                
                // Add a little visual feedback
                let flash = SKShapeNode(circleOfRadius: 30)
                flash.fillColor = .white
                flash.alpha = 0.8
                flash.position = location
                addChild(flash)
                
                let fadeOut = SKAction.sequence([
                    SKAction.fadeOut(withDuration: 0.2),
                    SKAction.removeFromParent()
                ])
                flash.run(fadeOut)
                break
            }
        }
    }
    
    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        guard let touch = touches.first else { return }
        let location = touch.location(in: self)
        
        // Move catcher horizontally only
        let newX = max(40, min(size.width - 40, location.x))
        catcher.position.x = newX
    }
    
    // MARK: - Physics Contact
    
    func didBegin(_ contact: SKPhysicsContact) {
        let bodyA = contact.bodyA
        let bodyB = contact.bodyB
        
        // Check if hotdog hit catcher
        if (bodyA.categoryBitMask == hotdogCategory && bodyB.categoryBitMask == catcherCategory) ||
           (bodyA.categoryBitMask == catcherCategory && bodyB.categoryBitMask == hotdogCategory) {
            
            // Find the hotdog node and remove it
            let hotdogNode = bodyA.categoryBitMask == hotdogCategory ? bodyA.node : bodyB.node
            hotdogNode?.removeFromParent()
            
            // Increase score
            score += 1
            updateViewModel()
            
            // Add visual feedback
            let scoreLabel = SKLabelNode(text: "+1")
            scoreLabel.fontSize = 24
            scoreLabel.fontColor = .yellow
            scoreLabel.position = catcher.position
            scoreLabel.position.y += 30
            addChild(scoreLabel)
            
            let moveUp = SKAction.moveBy(x: 0, y: 50, duration: 0.5)
            let fadeOut = SKAction.fadeOut(withDuration: 0.5)
            let remove = SKAction.removeFromParent()
            let sequence = SKAction.sequence([
                SKAction.group([moveUp, fadeOut]),
                remove
            ])
            scoreLabel.run(sequence)
        }
    }
}
