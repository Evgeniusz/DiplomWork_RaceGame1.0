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

extension UIViewController {
    
    func alertBackPause(_ title: String, _ message: String) {
        let alert = UIAlertController(title: title,
                                      message: message,
                                      preferredStyle: .actionSheet)
        
        let returnAction = UIAlertAction(title: "Back to game", style: .cancel){_ in
            
        }
        let quitAction = UIAlertAction(title: "Main menu", style: .destructive) {_ in
            let controller = ViewController()
            self.navigationController?.pushViewController(controller, animated: true)
        }
        alert.addAction(returnAction)
        alert.addAction(quitAction)
        
        present(alert, animated: true)
    }
}


extension UserDefaults {
    func set<T: Encodable>(encodable: T?, for key: String){
        if let data = try? JSONEncoder().encode(encodable){
            set(data, forKey: key)
        }
    }
    
    func get<T: Decodable>(decodableType: T.Type, for key: String) -> T?{
        guard let data = data(forKey: key) else {return nil}
        return try? JSONDecoder().decode(decodableType, from: data)
    }
}


