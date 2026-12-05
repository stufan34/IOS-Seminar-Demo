//
//  StoredAndDisplayedOpacityViewController.swift
//  Core Animation Test
//
//  Created by Siyan Chen on 30.11.26.
//
import UIKit

final class StoredAndDisplayedOpacityViewController: UIViewController {
    private let square = CALayer()
    private let readout = UILabel()

    override func viewDidLoad() {
        super.viewDidLoad()
        view.backgroundColor = .systemBackground

        square.bounds = CGRect(x: 0, y: 0, width: 140, height: 140)
        square.backgroundColor = UIColor.systemPurple.cgColor
        view.layer.addSublayer(square)

        readout.textAlignment = .center
        readout.numberOfLines = 2
        view.addSubview(readout)
    }

    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        square.position = CGPoint(x: view.bounds.midX, y: view.bounds.midY - 40)
        readout.frame = CGRect(x: 0, y: square.frame.maxY + 12,
                               width: view.bounds.width, height: 60)
    }

    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        playFade()
    }

    private func playFade() {
        let fade = CABasicAnimation(keyPath: "opacity")
        fade.fromValue = 1
        fade.toValue = 0
        fade.duration = 4
        fade.timingFunction = CAMediaTimingFunction(name: .linear)

        CATransaction.begin()
        CATransaction.setDisableActions(true)
        square.opacity = 0
        square.add(fade, forKey: "fade")
        CATransaction.commit()

        // Read both values halfway through the same fade.
        readout.text = ""
        DispatchQueue.main.asyncAfter(deadline: .now() + fade.duration / 2) { [weak self] in
            if let self, let displayed = self.square.presentation()?.opacity {
                let values = String(format: "Stored: %.2f    Displayed: %.2f",
                                    self.square.opacity, displayed)
                self.readout.text = "Halfway through the fade\n" + values
                print(values)
            }
        }
    }
}
