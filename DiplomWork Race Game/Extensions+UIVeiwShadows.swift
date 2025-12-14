//
//  Geometry.swift
//  DiplomWork Race Game
//
//  Created by Apple on 14.11.25.
//
import UIKit

extension UIView {
    
    func roundCorners (radius: CGFloat) {
        layer.cornerRadius = radius
    }

    func dropShadow(radius: CGFloat){
        layer.masksToBounds = false
        layer.shadowColor = UIColor.black.cgColor
        layer.shadowOffset = CGSize(width: 5, height: 5)
        layer.shadowOpacity = 0.3
        layer.shadowRadius = radius
        layer.shadowPath = UIBezierPath(roundedRect: bounds, cornerRadius: radius*2).cgPath
        layer.shouldRasterize = true
    }
}



