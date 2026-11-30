//
//  RasterizationViewController.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 30.11.26.
//

import UIKit
    
class DisplaylinkViewController: UIViewController {

    private let moon = CALayer()
    private var displayLink: CADisplayLink?

    private let centerPoint = CGPoint(x: 200, y: 400)
    private let radius: CGFloat = 400

    private var startTime: CFTimeInterval = 0
    private let duration: CFTimeInterval = 1

    override func viewDidLoad() {
        super.viewDidLoad()

        view.backgroundColor = .white
        setupLayer()
        startAnimation()
    }

    private func setupLayer() {

        let earth = CALayer()
        earth.frame = CGRect(
            x: 150,
            y: 350,
            width: 100,
            height: 100
        )
        earth.backgroundColor = UIColor.systemBlue.cgColor
        earth.cornerRadius = 50

        moon.frame = CGRect(
            x: 0,
            y: 0,
            width: 50,
            height: 50
        )

        moon.backgroundColor = UIColor.systemGray.cgColor
        moon.cornerRadius = 25

        view.layer.addSublayer(earth)
        view.layer.addSublayer(moon)
    }

    private func startAnimation() {

        startTime = CACurrentMediaTime()

        let link = CADisplayLink(
            target: self,
            selector: #selector(updateAnimation)
        )

        link.add(to: .main, forMode: .common)
        displayLink = link
    }

    @objc private func updateAnimation(_ link: CADisplayLink) {

        let elapsed = CACurrentMediaTime() - startTime

        // Normalize elapsed time between 0 and 1
        let progress = (elapsed / duration)
            .truncatingRemainder(dividingBy: 1)

        // Convert progress into an angle
        let angle = CGFloat(progress) * 2 * .pi

        // Calculate moon position
        let x = centerPoint.x + radius * cos(angle)
        let y = centerPoint.y + radius * sin(angle)

        // Update layer position
        moon.position = CGPoint(x: x, y: y)
    }

    override func viewWillDisappear(_ animated: Bool) {
        super.viewWillDisappear(animated)

        displayLink?.invalidate()
        displayLink = nil
    }
   }



