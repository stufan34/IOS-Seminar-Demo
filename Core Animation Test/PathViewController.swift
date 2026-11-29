//
//  PathViewController.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 29.11.26.
//
import UIKit

class PathViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("PathViewController loaded")

        view.backgroundColor = .black
        setupLayer()
    }
    
    private func setupLayer(){
        
        let path = UIBezierPath()
            path.addArc(
                withCenter: CGPoint(x: 200, y: 400),
                radius: 150,
                startAngle: 0,
                endAngle: 2 * .pi,
                clockwise: true
            )
        

        let moon = CALayer()
        moon.frame = CGRect(
            x: 100,
            y: 200,
            width: 50,
            height: 50
        )
        
        let earth = CALayer()
        earth.frame = CGRect(
            x: 150,
            y: 350,
            width: 100,
            height: 100
        )
        
        moon.backgroundColor =
            UIColor.systemGray.cgColor
        
        earth.backgroundColor =
            UIColor.systemBlue.cgColor

        moon.cornerRadius = 25
        earth.cornerRadius = 50
        
        view.layer.addSublayer(moon)
        view.layer.addSublayer(earth)
        
        let pathAnimation = CAKeyframeAnimation(keyPath: "position")
            pathAnimation.path = path.cgPath
            pathAnimation.duration = 5.0
            pathAnimation.rotationMode = .rotateAuto
            pathAnimation.repeatCount = .infinity

        moon.add(pathAnimation, forKey: "position")
        
    }
}
