import SwiftUI
import UIKit

/// The bridge from SwiftUI state to a UIKit view with an accessible CALayer.
struct SpeakerLayerView: UIViewRepresentable {
    let isMuted: Bool

    func makeUIView(context: Context) -> SpeakerIconView {
        let view = SpeakerIconView()
        view.setMuted(isMuted, animated: false)
        return view
    }

    func updateUIView(_ uiView: SpeakerIconView, context: Context) {
        // SwiftUI can update for unrelated reasons. Only a mute change starts a fade.
        uiView.setMuted(isMuted, animated: true)
    }
}

final class SpeakerIconView: UIView {
    private let speakerIcon = UIImageView(image: UIImage(
        systemName: "speaker.wave.2.fill",
        withConfiguration: UIImage.SymbolConfiguration(pointSize: 64, weight: .regular, scale: .medium)
    ))
    private var isMuted: Bool?

    override init(frame: CGRect) {
        super.init(frame: frame)
        // Match the SwiftUI symbol’s point size and keep its natural dimensions.
        speakerIcon.contentMode = .center
        speakerIcon.tintColor = .systemBlue
        speakerIcon.translatesAutoresizingMaskIntoConstraints = false
        addSubview(speakerIcon)
        NSLayoutConstraint.activate([
            speakerIcon.leadingAnchor.constraint(equalTo: leadingAnchor),
            speakerIcon.trailingAnchor.constraint(equalTo: trailingAnchor),
            speakerIcon.topAnchor.constraint(equalTo: topAnchor),
            speakerIcon.bottomAnchor.constraint(equalTo: bottomAnchor)
        ])
    }

    required init?(coder: NSCoder) {
        return nil
    }

    func setMuted(_ muted: Bool, animated: Bool) {
        guard isMuted != muted else { return }
        isMuted = muted

        let layer = speakerIcon.layer
        let targetOpacity: Float = muted ? 0.25 : 1
        // Continue from the visible opacity if the presenter taps again mid-fade.
        let currentOpacity = layer.presentation()?.opacity ?? layer.opacity
        layer.removeAnimation(forKey: "muteFade")

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        // Persist the final appearance after the explicit animation is removed.
        layer.opacity = targetOpacity

        if animated {
            let fade = CABasicAnimation(keyPath: "opacity")
            fade.fromValue = currentOpacity
            fade.toValue = targetOpacity
            fade.duration = 0.4
            fade.timingFunction = CAMediaTimingFunction(name: .linear)
            layer.add(fade, forKey: "muteFade")
        }

        CATransaction.commit()
    }
}
