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
            y: 100,
            width: 200,
            height: 200,
        )
        
        let textLayer = CATextLayer()

        textLayer.string = "Implicit Animation:"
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

        // Wait until the view is displayed
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            
            CATransaction.begin()
            CATransaction.setAnimationDuration(5.0)
            
            square.opacity = 0.0
            
            CATransaction.commit()
        }
    }
}
