//
//  Extensions+UIButtonGradient.swift
//  DiplomWork Race Game
//
//  Created by Apple on 14.12.25.
//

import UIKit

extension UIButton {
    func gradient(){
        let gradient = CAGradientLayer()
        gradient.colors = [
            UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
            UIColor.white.cgColor,
            UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
            UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
            UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
            UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor
        ]
        gradient.frame = bounds
        gradient.startPoint = CGPoint(x: 0, y: 0)
        gradient.endPoint = CGPoint(x: 1, y: 0.1)
        gradient.opacity = 0.8
        gradient.locations = [0, 0.5, 1]

//        layer.addSublayer(gradient)
        layer.insertSublayer(gradient, at: 0)
        
        let animation = CABasicAnimation(keyPath: "locations")
        animation.fromValue = [0, 0.2, 0.4]
        animation.toValue = [0.6, 0.8, 1]
            animation.duration = 5.0
            animation.repeatCount = .infinity
            gradient.add(animation, forKey: "gradientMove")
    }
}

