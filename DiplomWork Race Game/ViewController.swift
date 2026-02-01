//
//  ViewController.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//

import UIKit
import SnapKit
import AudioKit
import AVFAudio


class ViewController: UIViewController {
    
    let screen = UIScreen.main.bounds
    var textOnMainMutableOne = "Push".localized
    var textOnMainMutableTwo = "START".localized
    var textOnMainMutableThree = "maboy".localized
    let screenWidth = UIScreen.main.bounds.width
    let screenHeight = UIScreen.main.bounds.height
    let stammWeight:CGFloat = 402
    let stammHeight:CGFloat = 874
    var coefWidth: CGFloat = 0
    var coefHeight: CGFloat = 0
    let standartOffSetUnMuttable: CGFloat = 50
    var startBottomOfset: CGFloat = 150
    var globalOfssetBetweenLogoAndButtons: CGFloat = 500
    var offsetBetweenButtons: CGFloat = 50
    
    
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
        button.setTitle("START".localized, for: .normal)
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
        button.setTitle("Settings".localized, for: .normal)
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
        button.setTitle("Records".localized, for: .normal)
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
        self.uptimizationSizes()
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
            self.audioTapOnButton()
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
            make.top.equalToSuperview().offset(startBottomOfset)
            make.left.equalToSuperview().offset(standartOffSetUnMuttable)
            make.right.equalToSuperview().inset(standartOffSetUnMuttable)
            make.height.equalTo(gameNameLogo.snp.width).dividedBy(2.04)
        }
        
        buttonStartGame.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(gameNameLogo).offset(globalOfssetBetweenLogoAndButtons)
            make.left.equalTo(screen.origin.x).offset(standartOffSetUnMuttable)
            make.right.equalTo(screen.origin.y).inset(standartOffSetUnMuttable)
        }
        
        buttonSettings.snp.makeConstraints {make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonStartGame).offset(offsetBetweenButtons)
            make.left.equalTo(screen.origin.x).offset(standartOffSetUnMuttable)
            make.right.equalTo(screen.origin.y).inset(standartOffSetUnMuttable)
        }
        
        buttonRecords.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalTo(buttonSettings).offset(offsetBetweenButtons)
            make.left.equalTo(screen.origin.x).offset(standartOffSetUnMuttable)
            make.right.equalTo(screen.origin.y).inset(standartOffSetUnMuttable)
        }
        
        labelGoToAction.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.bottom.equalToSuperview().inset(offsetBetweenButtons)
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
    func uptimizationSizes() {
        if screenWidth < stammWeight {
            coefWidth = (stammWeight/screenWidth).rounded()
        } else if screenWidth > stammWeight {
            coefWidth = (screenWidth/stammWeight).rounded()
        } else if screenWidth == stammWeight {
            coefWidth = 1
        }
        
        if screenHeight < stammHeight {
            coefHeight = stammHeight/screenHeight
            startBottomOfset = startBottomOfset/coefHeight
            globalOfssetBetweenLogoAndButtons = globalOfssetBetweenLogoAndButtons/coefHeight
            offsetBetweenButtons = offsetBetweenButtons/coefHeight
        } else if screenHeight > stammHeight {
            coefHeight = screenHeight/stammHeight
            startBottomOfset = coefHeight*startBottomOfset
            globalOfssetBetweenLogoAndButtons = globalOfssetBetweenLogoAndButtons*coefHeight
            offsetBetweenButtons = offsetBetweenButtons*coefHeight
        } else if screenHeight == stammHeight {
            coefHeight = 1
        }
    }
    
    func audioTapOnButton(){
        guard let sound = Bundle.main.url(forResource: "DoorClose", withExtension: "mp3") else {return}
        
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        var player = try? AVAudioPlayer(contentsOf: sound)
        player?.play()
//        player = try? AVAudioPlayer(contentsOf: sound)
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            player?.stop()
        }
        
    }
   
}
