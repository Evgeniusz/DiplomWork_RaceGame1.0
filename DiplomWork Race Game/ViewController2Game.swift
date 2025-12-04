//
//  ViewController2Game.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//

import UIKit
import SnapKit

class ViewController2Game: UIViewController {
    
    var xPositionY:CGFloat = 0
    let screenHeight = UIScreen.main.bounds.height
    let screenWidth = UIScreen.main.bounds.width
    var carWidhth = CGFloat()
    var carHeight = CGFloat()
    var startCarOffsetInset = CGFloat()
    var speedDurationForAnimation = 3.0
    var recognizer = UIGestureRecognizer()
    var longTap = UILongPressGestureRecognizer()
    var timer = Timer()
    var xCarMotion: CGFloat = 20
    var standartDuration: Double = 0.3
    var standartOffsetInset: CGFloat = 120
    var standartOffsetButtonsSustem: CGFloat = 16
    var buttonsStandartOffsetInset: CGFloat = 50
    let standartOfsetInsetForLabels: CGFloat = 25
    let textLabelsSize: CGFloat = 50
    var pauseController = Int()
   
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("< Back", for: .normal)
        button.setTitleColor(.white, for: .normal)
        return button
    }()
    
    private let buttonLeft: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("←", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 50, weight: .bold)
        return button
    }()
    
    private let buttonRight: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("→", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 50, weight: .bold)
        return button
    }()

    private let car: UIImageView = {
        let car = UIImageView()
        car.dropShadow(radius: 10)
        car.image = UIImage(named: "evoX")
        return car
    }()
    
    private let timerLabel: UILabel = {
        let label = UILabel()
        label.text = "0"
        label.textColor = .white
        label.font = .systemFont(ofSize: 50)
        return label
    }()
    
    private let roadFrameContainer: UIView = {
        let frame = UIView()
        return frame
    }()
    
    private let motionObjectContainer: UIView = {
        let frame = UIView()
        return frame
    }()
    
    private let imageRoad: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let imageRoad2: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let imageRoad3: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let buttonStart: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(named: "goPng"), for: .normal)
        return button
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        checkCarDimensions()
        startGame()
        driveButtonsVision()
        buttonLeftAction()
        buttonRightAction()
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
//    MARK: Start screen build
    func startGame(){
        visualMainViewsBuild()
        imagesNaming()
        buttonStartAction()
        mainConstrainsBuildForStartScreen()
        buttonBackAction()
    }
    
    func visualMainViewsBuild(){
        view.backgroundColor = .white
        view.addSubview(roadFrameContainer)
        view.addSubview(motionObjectContainer)
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.addSubview(imageRoad3)
        view.addSubview(buttonStart)
        view.addSubview(buttonLeft)
        view.addSubview(buttonRight)
        motionObjectContainer.addSubview(car)
        view.addSubview(timerLabel)
        view.addSubview(backButton)
    }
    
    func imagesNaming(){
        imageRoad.image = UIImage(named: "roadOne-4")
        imageRoad2.image = UIImage(named: "roadOne2")
        imageRoad3.image = UIImage(named: "roadOne")
    }
    
    func checkCarDimensions(){
        carWidhth = screenWidth/4.5.rounded()
        carHeight = screenHeight/4.5.rounded()
        startCarOffsetInset = (screenWidth - carWidhth)/2.rounded()
        print(carHeight, carWidhth, startCarOffsetInset)
    }
    
    func mainConstrainsBuildForStartScreen(){
        buttonStart.snp.makeConstraints { make in
            make.center.equalToSuperview()
            make.width.equalTo(screenWidth/4)
            make.height.equalTo(screenHeight/9)
        }
        buttonLeft.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(buttonsStandartOffsetInset)
            make.bottom.equalToSuperview().inset(buttonsStandartOffsetInset)
            make.height.equalTo(60)
        }
        buttonRight.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(buttonsStandartOffsetInset)
            make.top.equalTo(buttonLeft.snp.top)
            make.left.equalTo(buttonLeft.snp.right).offset(buttonsStandartOffsetInset)
            make.width.equalTo(buttonLeft.snp.width)
        }
        roadFrameContainer.snp.makeConstraints { make in
            make.left.top.equalToSuperview()
            make.right.bottom.equalToSuperview()
        }
        imageRoad.snp.makeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        imageRoad2.snp.makeConstraints { make in
            make.height.width.equalTo(imageRoad)
            make.bottom.equalTo(imageRoad.snp.top).inset(standartOffsetInset)
        }
        imageRoad3.snp.makeConstraints { make in
            make.height.width.equalTo(imageRoad2)
            make.bottom.equalTo(imageRoad2.snp.top).inset(standartOffsetInset)
        }
        motionObjectContainer.snp.makeConstraints { make in
            make.left.top.equalTo(roadFrameContainer)
            make.width.height.equalTo(roadFrameContainer)
        }
        car.snp.makeConstraints { make in
            make.left.equalTo(motionObjectContainer).offset(startCarOffsetInset)
            make.right.equalTo(motionObjectContainer).inset(startCarOffsetInset)
            make.bottom.equalTo(motionObjectContainer).inset(75)
            make.width.equalTo(carWidhth)
            make.height.equalTo(carHeight)
        }
        
        timerLabel.snp.makeConstraints { make in
            make.right.equalToSuperview().inset(standartOfsetInsetForLabels)
            make.top.equalTo(backButton.snp.top)
        }
        
        backButton.snp.makeConstraints { make in
            make.left.top.equalToSuperview().offset(standartOffsetButtonsSustem)
        }
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        car.dropShadow(radius: 10)
        car.roundCorners(radius: xCarMotion)
        
    }
    
    func driveButtonsVision(){
        buttonLeft.isHidden = true
        buttonRight.isHidden = true
    }
//    MARK: Road animation block
    func motion(){
        pauseController = 1
        roadFrameContainer.bringSubviewToFront(imageRoad)
        roadFrameContainer.sendSubviewToBack(imageRoad3)
        imageRoad.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.top.equalTo(roadFrameContainer.snp.bottom).inset(xPositionY)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion2()
        }
    }
    
    func motion2(){
        imageRoad.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad2)
        imageRoad2.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.sendSubviewToBack(imageRoad)
        imageRoad.snp.makeConstraints { make in
            make.height.equalTo(roadFrameContainer).offset(standartOffsetInset)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad3.snp.top).inset(standartOffsetInset)
        }
        self.motion3()
    }
    
    func motion3(){
        pauseController = 2
        roadFrameContainer.bringSubviewToFront(imageRoad2)
        imageRoad2.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion4()
        }
    }
    
    func motion4(){
        imageRoad2.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad3)
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.sendSubviewToBack(imageRoad2)
        imageRoad2.snp.makeConstraints { make in
            make.height.equalTo(roadFrameContainer).offset(standartOffsetInset)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad.snp.top).inset(standartOffsetInset)
        }
        self.motion5()
    }
    
    func motion5(){
        pauseController = 3
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion6()
        }
    }
    
    func motion6(){
        imageRoad3.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad)
        imageRoad.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(roadFrameContainer.snp.height).offset(standartOffsetInset)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad3)
        roadFrameContainer.sendSubviewToBack(imageRoad3)
        imageRoad3.snp.makeConstraints { make in
            make.height.equalTo(roadFrameContainer).offset(standartOffsetInset)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad2.snp.top).inset(standartOffsetInset)
        }
        self.motion()
    }
// MARK: buttons actions with recognizers
    func buttonStartAction(){
        let action = UIAction{_ in
            self.motion()
            self.buttonStart.isHidden = true
            self.buttonLeft.isHidden = false
            self.buttonRight.isHidden = false
            self.timerLabelCounter()
        }
        buttonStart.addAction(action, for: .touchUpInside)
    }
//    MARK: "Left" block of code - left direction
    func buttonLeftAction(){
        let action = UIAction{_ in
            self.carMoveInButtonLeftAction()
        }
        buttonLeft.addAction(action, for: .touchUpInside)
        longTap = UILongPressGestureRecognizer(target: self, action: #selector(recognizedLongTap))
        longTap.minimumPressDuration = 0.5
        buttonLeft.addGestureRecognizer(longTap)
    }
    
    func carMoveInButtonLeftAction(){
        car.image = UIImage(named: "evoXLeft")
        UIView.animate(withDuration: standartDuration) {
            self.car.center.x -= 5
        } completion: { _ in
            self.car.image = UIImage(named: "evoX")
        }
        view.layoutIfNeeded()
    }
    
    func carMoveInButtonLeftActionLinear(){
        timer = Timer.scheduledTimer(withTimeInterval: standartDuration, repeats: true) { timer in
            if self.buttonLeft.isTouchInside == true {
                UIView.animate(withDuration: self.standartDuration, delay: 0, options: .curveLinear) {
                    self.car.center.x -= self.xCarMotion
                }
                self.view.layoutIfNeeded()
            }
        }
        timer.fire()
    }
    
    func carStop(){
        self.timer.invalidate()
        self.car.center.x += 0
        self.view.layoutIfNeeded()
    }

    @objc func recognizedLongTap(_ gesture: UILongPressGestureRecognizer){
        switch gesture.state {
        case .began:
                self.carMoveInButtonLeftActionLinear()
                car.image = UIImage(named: "evoXLeft")
        case .ended, .cancelled, .failed, .changed:
            self.carStop()
            self.car.image = UIImage(named: "evoX")
        default:
            break
        }
    }
    
//    MARK: "Right" block of code - right direction
    func buttonRightAction(){
        let action = UIAction { _ in
            self.carMoveInButtonRightAction()
        }
        buttonRight.addAction(action, for: .touchUpInside)
        let longTap2 = UILongPressGestureRecognizer(target: self, action: #selector(recognizerLongTapRight))
        buttonRight.addGestureRecognizer(longTap2)
        longTap2.minimumPressDuration = 0.5
    }
    
    func carMoveInButtonRightAction(){
        car.image = UIImage(named: "evoXRight")
        UIView.animate(withDuration: standartDuration) {
            self.car.center.x += 5
        } completion: { _ in
            self.car.image = UIImage(named: "evoX")
        }
    }
    
    @objc func recognizerLongTapRight(_ recognizer: UILongPressGestureRecognizer){
        switch recognizer.state {
        case .possible, .began :
            self.carMoveInButtonRightActionLinear()
            self.car.image = UIImage(named: "evoXRight")
        case .changed, .ended, .cancelled, .failed:
            self.carStop()
            self.car.image = UIImage(named: "evoX")
        default:
            break
        }
    }
    
    func carMoveInButtonRightActionLinear(){
        timer = Timer.scheduledTimer(withTimeInterval: standartDuration, repeats: true) { timer in
            if self.buttonRight.isTouchInside {
                UIView.animate(withDuration: self.standartDuration, delay: 0, options: .curveLinear) {
                    self.car.center.x += self.xCarMotion
                }
                self.view.layoutIfNeeded()
            }
        }
        timer.fire()
    }
//    MARK: Timer - dont forget to invalidate()
    func timerLabelCounter(){
        var seconds = 0
        let shadow = NSShadow()
        shadow.shadowOffset = CGSize(width: 5, height: 5)
        shadow.shadowColor = UIColor.black
        shadow.shadowBlurRadius = 10
        
        let atributesForSeconds: [NSAttributedString.Key: Any] = [
            .shadow: shadow,
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: 50)        ]
        let atributedString = NSMutableAttributedString(string: "\(seconds)", attributes: atributesForSeconds)
        timerLabel.attributedText = atributedString
        
        let timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
            seconds += 1
            self.timerLabel.text = "\(seconds)"
        }
        timer.fire()
        view.layoutIfNeeded()
    }
    
    func buttonBackAction(){
        let action = UIAction {_ in
            self.alertBackPause("Pause", "Wait for you")
            self.pauseSwitcher()
        }
        backButton.addAction(action, for: .touchUpInside)
    }
    
    func pauseSwitcher() {
        switch pauseController {
        case 1: xPositionY = imageRoad.frame.origin.y
        case 2: xPositionY = imageRoad2.frame.origin.y
        case 3: xPositionY = imageRoad3.frame.origin.y
        default: return
        }
    }
    
//    func pause (caseInt: Int) {
//        if caseInt == 1 {
//            let x = imageRoad.frame.origin.y
//            
//        } else if caseInt == 2{
//            print("2")
//            
//        } else if caseInt == 3{
//            print("3")
//        }
//    }
    
    
}
