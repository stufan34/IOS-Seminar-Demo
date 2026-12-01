import SwiftUI
import UIKit
import QuartzCore

struct PerspectiveOrbitDemo: View {
    @State private var tilted = false
    @State private var perspective = true

    var body: some View {
        VStack(spacing: 16) {
            OrbitCanvas(tilted: tilted, perspective: perspective)
                .clipShape(RoundedRectangle(cornerRadius: 24))
                .accessibilityLabel("A moon orbiting a blue planet")

            Picker("Orbit", selection: $tilted) {
                Text("Flat orbit").tag(false)
                Text("Tilted orbit").tag(true)
            }
            .pickerStyle(.segmented)

            Toggle("Perspective", isOn: $perspective)
                .disabled(!tilted)
        }
        .padding()
    }
}

private struct OrbitCanvas: UIViewRepresentable {
    let tilted: Bool
    let perspective: Bool

    func makeUIView(context: Context) -> OrbitView { OrbitView(frame: .zero) }

    func updateUIView(_ view: OrbitView, context: Context) {
        view.configure(tilted: tilted, perspective: perspective)
    }
}

private final class OrbitView: UIView {
    // A transform layer preserves depth between the planet and moon.
    private let scene = CATransformLayer()
    private let planet = CAGradientLayer()
    private let moon = CAGradientLayer()
    private let startTime = CACurrentMediaTime()
    private var tilted = false
    private var perspective = false
    private var lastSize = CGSize.zero

    override init(frame: CGRect) {
        super.init(frame: frame)
        backgroundColor = UIColor(red: 0.035, green: 0.055, blue: 0.11, alpha: 1)
        layer.addSublayer(scene)
        for body in [planet, moon] {
            body.startPoint = CGPoint(x: 0.2, y: 0)
            body.endPoint = CGPoint(x: 0.8, y: 1)
            body.masksToBounds = true
            scene.addSublayer(body)
        }
        planet.colors = [UIColor.systemTeal.cgColor, UIColor.systemBlue.cgColor,
                         UIColor(red: 0.04, green: 0.10, blue: 0.35, alpha: 1).cgColor]
        moon.colors = [UIColor.white.cgColor, UIColor.systemGray2.cgColor]
    }

    required init?(coder: NSCoder) { fatalError("Use init(frame:)") }

    func configure(tilted: Bool, perspective: Bool) {
        let orbitChanged = self.tilted != tilted
        self.tilted = tilted
        self.perspective = perspective

        // Toggling perspective changes only the projection. The orbit keeps playing.
        CATransaction.begin()
        CATransaction.setDisableActions(true)
        updatePerspective()
        if orbitChanged && bounds.size != .zero { installOrbit() }
        CATransaction.commit()
    }

    override func layoutSubviews() {
        super.layoutSubviews()
        guard bounds.size != lastSize, bounds.width > 0, bounds.height > 0 else { return }
        lastSize = bounds.size

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        scene.bounds = CGRect(origin: .zero, size: bounds.size)
        scene.position = CGPoint(x: bounds.midX, y: bounds.midY)
        planet.position = CGPoint(x: scene.bounds.midX, y: scene.bounds.midY)
        let radius = orbitRadius
        for (body, diameter) in [(planet, radius * 1.04), (moon, radius * 0.32)] {
            body.bounds = CGRect(x: 0, y: 0, width: diameter, height: diameter)
            body.cornerRadius = diameter / 2
        }
        updatePerspective()
        installOrbit()
        CATransaction.commit()
    }

    private var orbitRadius: CGFloat { min(bounds.width, bounds.height) * 0.36 }

    private func updatePerspective() {
        var projection = CATransform3DIdentity
        if tilted && perspective && orbitRadius > 0 {
            let eyeDistance = 3 * orbitRadius
            projection.m34 = -1 / eyeDistance
        }
        scene.sublayerTransform = projection
    }

    private func installOrbit() {
        let radius = orbitRadius
        let center = planet.position
        let tilt: CGFloat = tilted ? 78 * .pi / 180 : 0
        var positions: [NSValue] = []
        var depths: [NSNumber] = []

        // Tilt the same circle around its horizontal axis. A positive z comes forward.
        for step in 0...120 {
            let angle = 2 * CGFloat.pi * CGFloat(step) / 120
            let x = radius * cos(angle)
            let y = radius * sin(angle)
            positions.append(NSValue(cgPoint: CGPoint(x: center.x + x,
                                                      y: center.y + y * cos(tilt))))
            depths.append(NSNumber(value: Double(y * sin(tilt))))
        }

        let position = CAKeyframeAnimation(keyPath: "position")
        position.values = positions
        let depth = CAKeyframeAnimation(keyPath: "zPosition")
        depth.values = depths

        // One start time and duration keep both properties at the same orbital angle.
        // Reusing the original start time also preserves phase when the orbit changes.
        let orbit = CAAnimationGroup()
        orbit.duration = 6
        position.duration = orbit.duration
        depth.duration = orbit.duration
        orbit.animations = [position, depth]
        orbit.timingFunction = CAMediaTimingFunction(name: .linear)
        orbit.repeatCount = .infinity
        orbit.beginTime = moon.convertTime(startTime, from: nil)
        moon.position = CGPoint(x: center.x + radius, y: center.y)
        moon.add(orbit, forKey: "orbit")
    }
}

#Preview {
    PerspectiveOrbitDemo()
}
