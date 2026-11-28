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
            y: 300,
            width: 200,
            height: 200
        )
        
        square.backgroundColor =
        UIColor.systemPurple.cgColor

        square.cornerRadius = 0
        
        view.layer.addSublayer(square)
        
        let opacityAnimation = CABasicAnimation(
                    keyPath: "opacity")
        
        opacityAnimation.fromValue = 1.0
        opacityAnimation.toValue = 0
        opacityAnimation.duration = 2
        opacityAnimation.repeatCount = .infinity
        opacityAnimation.autoreverses = true
        opacityAnimation.timingFunction = CAMediaTimingFunction(name: .easeInEaseOut)

        square.add(opacityAnimation, forKey: "opacity")
    }
}
