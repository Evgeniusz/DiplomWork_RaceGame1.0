//
//  ViewController.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//

import UIKit
import SnapKit


class ViewController: UIViewController {
    
    let screen = UIScreen.main.bounds
    var textOnMainMutableOne = "Push"
    var textOnMainMutableTwo = "START"
    var textOnMainMutableThree = "maboy"
    
    
    private let labelGoToAction: UILabel = {
        let label = UILabel()
        return label
    }()
    
    private let imageLogo: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        return image
    }()
    
    private let gameNameLogo: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let buttonStartGame: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("START", for: .normal)
        button.setTitleColor(.white, for: .normal)
//        button.titleLabel?.font = UIFont(name: "Konstant", size: 20)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.backgroundColor = .red
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.black.cgColor
        button.gradient()
        return button
    }()
    
    private let buttonSettings: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Settings", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.backgroundColor = UIColor(red: 252/255, green: 208/255, blue: 0, alpha: 1)
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.black.cgColor
        return button
    }()
    
    private let buttonRecords: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("Records", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .boldSystemFont(ofSize: 20)
        button.backgroundColor =  UIColor(red: 66/255, green: 177/255, blue: 51/255, alpha: 1)
        button.layer.cornerRadius = 5
        button.layer.borderWidth = 2
        button.layer.borderColor = UIColor.black.cgColor
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        self.firstStart()
        // Do any additional setup after loading the view.
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        buttonStartGame.gradient()
        buttonRecords.gradient()
        buttonSettings.gradient()
    }
    
    func firstStart(){
        addSubViewsAll()
        subViewsConfiguration()
        atributesForLabel()
        self.goToStartGameAction()
        self.goToSettingsPageAction()
        self.goToReccordsPageAction()
                
    }
    // MARK: Actions to buttons
    private func goToStartGameAction () {
        let action = UIAction { _ in
            self.gamePage()
        }
        buttonStartGame.addAction(action, for: .touchUpInside)
    }
    
    private func goToSettingsPageAction() {
        let action = UIAction {_ in
            self.settingsPage()
        }
        buttonSettings.addAction(action, for: .touchUpInside)
    }
    
    private func goToReccordsPageAction(){
        let action = UIAction { _ in
            self.recordsPage()
        }
        buttonRecords.addAction(action, for: .touchUpInside)
    }
    
    fileprivate func addSubViewsAll() {
        view.addSubview(imageLogo)
        view.addSubview(gameNameLogo)
        view.addSubview(buttonStartGame)
        view.addSubview(buttonSettings)
        view.addSubview(buttonRecords)
        view.addSubview(labelGoToAction)
    }
    
    fileprivate func subViewsConfiguration() {
        imageLogo.image = UIImage(named: "ImageStart")
        imageLogo.snp.makeConstraints{ make in
            make.top.equalTo(0)
            make.left.equalTo(0)
            make.height.equalToSuperview()
        }
        
        gameNameLogo.image = UIImage(named: "LogoTwo")
        gameNameLogo.snp.makeConstraints{ make in
            make.top.equalToSuperview().offset(150)
            make.centerX.equalToSuperview()
        }
        
        buttonStartGame.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(gameNameLogo).offset(500)
            make.left.equalTo(screen.origin.x).offset(50)
            make.right.equalTo(screen.origin.y).inset(50)
        }
        
        buttonSettings.snp.makeConstraints {make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonStartGame).offset(50)
            make.left.equalTo(screen.origin.x).offset(50)
            make.right.equalTo(screen.origin.y).inset(50)
        }
        
        buttonRecords.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonSettings).offset(50)
            make.left.equalTo(screen.origin.x).offset(50)
            make.right.equalTo(screen.origin.y).inset(50)
        }
        
        labelGoToAction.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().inset(50)
        }
    }
    
    func atributesForLabel(){
        
        let shadow = NSShadow()
        shadow.shadowOffset = CGSize(width: 0, height: 0)
        shadow.shadowColor = UIColor.white
        shadow.shadowBlurRadius = 10
        
        let atributedStringFirst: [NSAttributedString.Key : Any] = [
            .shadow: shadow,
            .font: UIFont.systemFont(ofSize: 16, weight: .light),
            .foregroundColor: UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 1)
        ]
        
        let atributedStringSecond: [NSAttributedString.Key : Any] = [
            .shadow: shadow,
            .font: UIFont.systemFont(ofSize: 20, weight: .bold),
            .foregroundColor: UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 1)
        ]
        
        let atributedTextThree: [NSAttributedString.Key : Any] = [
            .shadow: shadow,
            .font: UIFont.systemFont(ofSize: 16, weight: .light),
            .foregroundColor: UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 1)
        ]
        
        let stringToLable = NSMutableAttributedString(string: textOnMainMutableOne, attributes: atributedStringFirst)
        let stringToLableTwo = NSAttributedString(string: textOnMainMutableTwo, attributes: atributedStringSecond)
        let stringToLableThree = NSAttributedString(string: textOnMainMutableThree, attributes: atributedTextThree)
        
        stringToLable.append(stringToLableTwo)
        stringToLable.append(stringToLableThree)
        
        labelGoToAction.attributedText = stringToLable
    }
        //MARK: navigation func
    func gamePage(){
        let controller = ViewController2Game()
        navigationController?.pushViewController(controller, animated: true)
        }
    
    func settingsPage(){
        let controllerSettings = ViewController3Settings()
        navigationController?.pushViewController(controllerSettings, animated: true)
    }
    
    func recordsPage() {
        let controller = ViewController4Records()
        navigationController?.pushViewController(controller, animated: true)
    }
    
    func gradientMove(){
        let arrayButtons: [UIButton] = [buttonStartGame, buttonSettings, buttonRecords]
//        let button = buttonStartGame
        for button in arrayButtons {
            let gradient = CAGradientLayer()
            gradient.colors = [
                UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
                UIColor.white.cgColor,
                UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor
//                UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
//                UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor,
//                UIColor.init(red: 255/255, green: 219/255, blue: 225/255, alpha: 0).cgColor
            ]
           
            gradient.frame = button.layer.visibleRect
            gradient.startPoint = CGPoint(x: 0, y: 0)
            gradient.endPoint = CGPoint(x: 1, y: 0.1)
            gradient.opacity = 0.8
            gradient.locations = [0, 1, 2]
            
            //        layer.addSublayer(gradient)
            button.layer.insertSublayer(gradient, at: 0)
            
            let animation = CABasicAnimation(keyPath: "locations")
            animation.fromValue = [0, 0.2, 0.4]
            animation.toValue = [0.6, 0.8, 1.5]
    
            animation.duration = 5.0
            animation.repeatCount = .infinity
        
            gradient.add(animation, forKey: "gradientMove")
        }
//            let button = buttonStartGame
//            
//
//            let gradient = CAGradientLayer()
//            gradient.frame = button.bounds
//            gradient.colors = [
//                UIColor.red.cgColor,
//                UIColor.blue.cgColor,
//                UIColor.green.cgColor
//            ]
//            gradient.startPoint = CGPoint(x: 0, y: 0.5)
//            gradient.endPoint = CGPoint(x: 1, y: 0.5)
//            gradient.locations = [0, 0.5, 1]
//            
//
//            button.layer.insertSublayer(gradient, at: 0)
//            
//
//            let animation = CABasicAnimation(keyPath: "locations")
//            animation.fromValue = [0, 0.2, 0,4]
//        animation.toValue = [0,5, 0.8, 1]
//            animation.duration = 7.0
//            animation.repeatCount = .infinity
//            gradient.add(animation, forKey: "gradientMove")
//            

        }
//        var arrayButtons: [UIButton] = [buttonStartGame, buttonSettings, buttonRecords]
//        let gradient = CAGradientLayer()
//        
//        for button in arrayButtons {
//            UIView.animate(withDuration: 3) {
//                button.gradient()
//                gradient.locations = [0, 0.5, 1]
//            } completion: { _ in
//                gradient.removeFromSuperlayer()
//            }
//        }
    
   
}
