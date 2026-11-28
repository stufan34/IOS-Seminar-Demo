//
//  ImplicitViewController.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 28.11.26.
//
import UIKit

class ImplicitViewController: UIViewController {
    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("ImplicitViewController loaded")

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

        // Wait until the view is displayed
        DispatchQueue.main.asyncAfter(deadline: .now() + 10) {

            CATransaction.begin()
            CATransaction.setAnimationDuration(10.0)

            // Pure implicit animation
            square.opacity = 0.0

            CATransaction.commit()
        }
    }
}
