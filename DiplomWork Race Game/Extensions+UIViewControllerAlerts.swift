//
//  Extensions+UIViewControllerAlerts.swift
//  DiplomWork Race Game
//
//  Created by Apple on 14.12.25.
//

import UIKit

extension UIViewController {
    
//    func alertBackPause(_ title: String, _ message: String) {
//        let alert = UIAlertController(title: title,
//                                      message: message,
//                                      preferredStyle: .actionSheet)
//        
//        let returnAction = UIAlertAction(title: "Back to game", style: .cancel){_ in
//            
//        }
//        let quitAction = UIAlertAction(title: "Main menu", style: .destructive) {_ in
//            let controller = ViewController()
//            self.navigationController?.pushViewController(controller, animated: true)
//        }
//        alert.addAction(returnAction)
//        alert.addAction(quitAction)
//        
//        present(alert, animated: true)
//    }
    
    func alertBackPause(_ title: String,
                        _ message: String,
                        returnHandlerAction: (() -> Void)? = nil,
                        quitActionHandler: (() -> Void)? = nil){
        let alert = UIAlertController(title: title, message: message, preferredStyle: .actionSheet)
        
        let returnAction = UIAlertAction(title: "Back to game", style: .cancel){ _ in
            returnHandlerAction?()
        }
        let quitAction = UIAlertAction(title: "Main menu", style: .destructive){_ in
            quitActionHandler?()
        }
        alert.addAction(returnAction)
        alert.addAction(quitAction)
        
        present(alert, animated: true)
    }
    
}
