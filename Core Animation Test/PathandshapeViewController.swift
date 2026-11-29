//
//  PathandShape.swift
//  Core Animation Test
//
//  Created by Süeda Tufan on 29.11.26.
//

import UIKit

class PathandshapeViewController: UIViewController {

    override func viewDidLoad() {
        super.viewDidLoad()
        
        print("PathViewController loaded")

        view.backgroundColor = .white
        setupLayer4()
        setupLayer3()
        setupLayer2()
        setupLayer()
    }
    
    private func setupLayer(){
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = UIBezierPath(ovalIn: CGRect(x: 130, y: 350, width: 120, height: 120)).cgPath
        shapeLayer.strokeColor = UIColor.systemGreen.cgColor
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.lineWidth = 5
        shapeLayer.strokeEnd = 0

        view.layer.addSublayer(shapeLayer)

        let anim = CABasicAnimation(keyPath: "strokeEnd")
        anim.fromValue = 0
        anim.toValue = 0.25
        anim.duration = 5
        anim.repeatCount = .infinity
        shapeLayer.strokeEnd = 0.75
        shapeLayer.add(anim, forKey: "drawStroke")
        
    }
    
    private func setupLayer2(){
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = UIBezierPath(ovalIn: CGRect(x: 125, y: 345, width: 130, height: 130)).cgPath
        shapeLayer.strokeColor = UIColor.systemYellow.cgColor
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.lineWidth = 5
        shapeLayer.strokeEnd = 0

        view.layer.addSublayer(shapeLayer)

        let anim = CABasicAnimation(keyPath: "strokeEnd")
        anim.fromValue = 0
        anim.toValue = 0.5
        anim.duration = 5
        anim.repeatCount = .infinity
        shapeLayer.strokeEnd = 0.75
        shapeLayer.add(anim, forKey: "drawStroke")
        
    }
    
    private func setupLayer3(){
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = UIBezierPath(ovalIn: CGRect(x: 120, y: 340, width: 140, height: 140)).cgPath
        shapeLayer.strokeColor = UIColor.systemOrange.cgColor
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.lineWidth = 5
        shapeLayer.strokeEnd = 0

        view.layer.addSublayer(shapeLayer)

        let anim = CABasicAnimation(keyPath: "strokeEnd")
        anim.fromValue = 0
        anim.toValue = 0.75
        anim.duration = 5
        anim.repeatCount = .infinity
        shapeLayer.strokeEnd = 0.75
        shapeLayer.add(anim, forKey: "drawStroke")
        
    }
    
    private func setupLayer4(){
        
        let shapeLayer = CAShapeLayer()
        shapeLayer.path = UIBezierPath(ovalIn: CGRect(x: 115, y: 335, width: 150, height: 150)).cgPath
        shapeLayer.strokeColor = UIColor.systemRed.cgColor
        shapeLayer.fillColor = UIColor.clear.cgColor
        shapeLayer.lineWidth = 5
        shapeLayer.strokeEnd = 0

        view.layer.addSublayer(shapeLayer)

        let anim = CABasicAnimation(keyPath: "strokeEnd")
        anim.fromValue = 0
        anim.toValue = 1
        anim.duration = 5
        anim.repeatCount = .infinity
        shapeLayer.strokeEnd = 0.75
        shapeLayer.add(anim, forKey: "drawStroke")
        
    }
}
