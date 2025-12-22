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
    
    func allertIntersection(_ title: String, restartButton: (()->Void)? = nil, mainMenuButton: (()->Void)? = nil){
        let alert = UIAlertController(title: title, message: nil, preferredStyle: .actionSheet)
        
        let restartButton = UIAlertAction(title: "Restart", style: .cancel) {_ in
            restartButton?()
        }
        let mainMenu = UIAlertAction(title: "Menu", style: .destructive){_ in
            mainMenuButton?()
        }
        
        let crashContainer = UIView()
        let crashView = UIImageView()
        
   
        crashView.image = UIImage(named: "crash")
        crashContainer.addSubview(crashView)
        alert.view.addSubview(crashContainer)
        
        crashView.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(50)
            make.centerX.equalToSuperview()
            make.left.right.equalToSuperview()
            make.height.equalTo(crashView.snp.width)
        }
        
        crashContainer.snp.makeConstraints { make in
            make.bottom.equalTo(alert.view.snp.top).offset(-50)
            make.left.right.equalToSuperview()
            make.height.equalTo(crashContainer.snp.width)
        }
        
        
        alert.addAction(restartButton)
        alert.addAction(mainMenu)
        
        present(alert, animated: true)
    }
    
}
