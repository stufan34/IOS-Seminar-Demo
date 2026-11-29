//
//  ExplicitViewController.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 28.11.26.
//
import UIKit

class ExplicitViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("ExplicitViewController loaded")

        view.backgroundColor = .white
        setupSquareLayer()
    }

    private func setupSquareLayer(){
        let square = CALayer()
        square.frame = CGRect(
            x: 100,
            y: 100,
            width: 200,
            height: 200
        )
        
        let textLayer = CATextLayer()

        textLayer.string = "Explicit Animation:"
        textLayer.frame = CGRect(
            x: 95,
            y: 40,
            width: square.bounds.width,
            height: 50
        )

        textLayer.fontSize = 20
        textLayer.foregroundColor = UIColor.black.cgColor
        textLayer.alignmentMode = .center
        
        square.backgroundColor =
        UIColor.systemPurple.cgColor

        square.cornerRadius = 0
        
        view.layer.addSublayer(square)
        view.layer.addSublayer(textLayer)
        
        let opacityAnimation = CABasicAnimation(
                    keyPath: "opacity")
        
        opacityAnimation.fromValue = 1.0
        opacityAnimation.toValue = 0
        opacityAnimation.duration = 5

        square.add(opacityAnimation, forKey: "opacity")
    }
}


//opacityAnimation.repeatCount = .infinity
//opacityAnimation.autoreverses = true
//opacityAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)
