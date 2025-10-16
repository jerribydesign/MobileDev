//
//  scratches.swift
//  Touch and Gesture
//
//  Created by Jericho Sanchez on 9/20/25.
//

// GameScene.swift
import SpriteKit

final class GameScene: SKScene, SKPhysicsContactDelegate {

    var onScore: ((Int) -> Void)?

    struct Category {
        static let yarn: UInt32 = 1 << 0
        static let world: UInt32 = 1 << 1
    }

    private var lastPoints: [UITouch: CGPoint] = [:]
    private var spawnTimer: TimeInterval = 0
    private var spawnInterval: TimeInterval = 0.9

    override func didMove(to view: SKView) {
        // FIX: use SKColor directly, no SwiftUI Color
        backgroundColor = SKColor.white   // or SKColor.black if you prefer

        physicsWorld.gravity = CGVector(dx: 0, dy: -7.5)
        physicsWorld.contactDelegate = self
        view.isMultipleTouchEnabled = true

        physicsBody = SKPhysicsBody(edgeLoopFrom: frame)
        physicsBody?.categoryBitMask = Category.world
        physicsBody?.collisionBitMask = Category.yarn
    }

    // MARK: - Spawning yarn balls
    private func spawnYarn() {
        let texName = "yarn" // <- must exist in Assets.xcassets
        let node: SKSpriteNode
        if let img = UIImage(named: texName) {
            node = SKSpriteNode(texture: SKTexture(image: img))
        } else {
            node = SKSpriteNode(color: .red, size: CGSize(width: 44, height: 44))
        }

        node.name = "yarn"
        node.zPosition = 1
        let margin: CGFloat = 40
        node.position = CGPoint(x: CGFloat.random(in: margin...(size.width - margin)), y: -20)

        node.physicsBody = SKPhysicsBody(circleOfRadius: max(node.size.width, node.size.height)/2)
        node.physicsBody?.categoryBitMask = Category.yarn
        node.physicsBody?.collisionBitMask = Category.world
        addChild(node)

        let vY = CGFloat.random(in: 900...1200)
        let vX = CGFloat.random(in: -120...120)
        node.physicsBody?.velocity = CGVector(dx: vX, dy: vY)
        node.physicsBody?.angularVelocity = CGFloat.random(in: -3...3)
    }

    // MARK: - Game loop
    override func update(_ currentTime: TimeInterval) {
        spawnTimer += 1.0 / 60.0
        if spawnTimer >= spawnInterval {
            spawnTimer = 0
            spawnYarn()
        }
    }

    // MARK: - Scratch trail + hit detection
    private func addScratchTrail(from p0: CGPoint, to p1: CGPoint) {
        let path = CGMutablePath()
        path.move(to: p0)
        path.addLine(to: p1)

        let line = SKShapeNode(path: path)
        line.strokeColor = .black
        line.lineWidth = 6
        line.alpha = 0.5
        line.zPosition = 5
        addChild(line)
        line.run(.sequence([.fadeOut(withDuration: 0.25), .removeFromParent()]))

        physicsWorld.enumerateBodies(alongRayStart: p0, end: p1) { body, _, _, _ in
            if body.categoryBitMask & Category.yarn != 0, let node = body.node {
                self.slice(node)
            }
        }
    }

    private func slice(_ node: SKNode) {
        node.removeFromParent()
        onScore?(1)
    }

    // MARK: - Multi-touch
    override func touchesBegan(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { lastPoints[t] = t.location(in: self) }
    }

    override func touchesMoved(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches {
            guard let prev = lastPoints[t] else { continue }
            let now = t.location(in: self)
            if hypot(now.x - prev.x, now.y - prev.y) > 2 {
                addScratchTrail(from: prev, to: now)
                lastPoints[t] = now
            }
        }
    }

    override func touchesEnded(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { lastPoints.removeValue(forKey: t) }
    }

    override func touchesCancelled(_ touches: Set<UITouch>, with event: UIEvent?) {
        for t in touches { lastPoints.removeValue(forKey: t) }
    }
}
