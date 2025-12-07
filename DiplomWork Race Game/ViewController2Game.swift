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
    let coeficiente: Double = 1.8                            //road lenght and speed changing (visual)
    var carWidhth = CGFloat()
    var carHeight = CGFloat()
    var startCarOffsetInset = CGFloat()
    var carCurrentLeftOffset: CGFloat = 0
    var carCurrentRightOffset: CGFloat = 0
    var speedDurationForAnimation = 3.0                      //speed changing (programm)
    var recognizer = UIGestureRecognizer()
    var longTap = UILongPressGestureRecognizer()
    var timer = Timer()
    var xCarMotion: CGFloat = 20                           //long cornering change
    var standartDuration: Double = 0.3
    var standartOffsetInset: CGFloat = 45
    var standartOffsetButtonsSustem: CGFloat = 16
    var buttonsStandartOffsetInset: CGFloat = 50
    let standartOfsetInsetForLabels: CGFloat = 25
    let textLabelsSize: CGFloat = 50
    var loadNametoFunction = UIImageView()
    var pauseController: Int = 1
    var arrayStart: [UIImageView] = []
    var arrayStart2: [UIImageView] = []
    var arrayStart3: [UIImageView] = []
    var arrayTrees: [String] = ["tree","tree2","tree3"]
    var arrayCars: [String] = ["ferarri", "bmwM1", "evoX"]
    var arrayBigCarsRotate: [String] = ["bigCar", "bigCar1", "bigCar2", "bigCar3"]
    var arrayCarsR: [String] = ["ferarriR", "bmwM1R", "evoXR"]
    var arayBigCarsRotate: [String] = ["bigCarR", "bigCarR1", "bigCarR2", "bigCarR3"]
    var arrayObjects: [UIImageView] = []
    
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
    
    private let leftRoadContainer: UIImageView = {
        let object = UIImageView()
        //        object.backgroundColor = .orange
        return object
    }()
    
    private let rightRoadContainer: UIImageView = {
        let object = UIImageView()
//        object.backgroundColor = .orange
        return object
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
        carsOnFirstScreenBeforeStart()
    }
    
    func visualMainViewsBuild(){
        view.backgroundColor = .white
        view.addSubview(roadFrameContainer)
        view.addSubview(motionObjectContainer)
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.addSubview(imageRoad3)
        motionObjectContainer.addSubview(car) // добавить препятствия перед авто что бы она проезжала снизу
        motionObjectContainer.addSubview(leftRoadContainer)
        motionObjectContainer.addSubview(rightRoadContainer)
        view.addSubview(buttonStart)
        view.addSubview(buttonLeft)
        view.addSubview(buttonRight)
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
            make.height.equalTo(screenHeight*coeficiente)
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
            make.width.equalTo(roadFrameContainer)
            make.height.equalTo(screenHeight*coeficiente)
        }
        
        carCurrentLeftOffset = startCarOffsetInset // проба перемещений через констрейнтс из за лэйаут бага
        carCurrentRightOffset = startCarOffsetInset
        
        car.snp.makeConstraints { make in
            make.left.equalTo(motionObjectContainer).offset(carCurrentLeftOffset)
            make.right.equalTo(motionObjectContainer).inset(carCurrentRightOffset)
            make.bottom.equalTo(roadFrameContainer).inset(75)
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
        
        leftRoadContainer.snp.makeConstraints { make in
            make.left.top.bottom.equalToSuperview()
            make.width.equalTo(50)
        }
        
        rightRoadContainer.snp.makeConstraints { make in
            make.right.top.bottom.equalToSuperview()
            make.width.equalTo(leftRoadContainer.snp.width)
        }
        pauseController = 6
        createTrees(array: arrayTrees, controller: pauseController)
        createTreesRight(array: arrayTrees, controller: pauseController)

        
        pauseController = 5
        createTrees(array: arrayTrees, controller: pauseController)
        createTreesRight(array: arrayTrees, controller: pauseController)

        pauseController = 4
        createTrees(array: arrayTrees, controller: pauseController)
        createTreesRight(array: arrayTrees, controller: pauseController)
        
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
            make.height.equalTo(screenHeight*coeficiente)
            make.top.equalTo(roadFrameContainer.snp.bottom).inset(xPositionY)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion2()
            self.deleteTree(array: self.arrayStart)
            self.arrayStart.removeAll()                  //Point
            self.globalFuncCreateTrees()
        }
    }
    
    func motion2(){
        pauseController = 6
        imageRoad.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad2)
        imageRoad2.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficiente)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.sendSubviewToBack(imageRoad)
        imageRoad.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficiente)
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
            make.height.equalTo(screenHeight*coeficiente)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion4()
            self.deleteTree(array: self.arrayStart2)
            self.arrayStart2.removeAll()
            self.globalFuncCreateTrees()
        }
    }
    
    func motion4(){
        pauseController = 5
        imageRoad2.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad3)
        
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficiente)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.sendSubviewToBack(imageRoad2)
        imageRoad2.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficiente)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad.snp.top).inset(standartOffsetInset)
        }

    
        self.motion5()
    }
    
    func motion5(){
        roadFrameContainer.bringSubviewToFront(imageRoad3)
       
        pauseController = 3
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficiente)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
            self.view.layoutIfNeeded()
        } completion: { _ in
            self.motion6()
            self.deleteTree(array: self.arrayStart3)
            self.arrayStart3.removeAll()
            self.globalFuncCreateTrees()
        }
    }
    
    func motion6(){
        pauseController = 6
        imageRoad3.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad)
        
        imageRoad.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficiente)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad3)
        roadFrameContainer.sendSubviewToBack(imageRoad3)
        imageRoad3.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficiente)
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
            carCurrentLeftOffset -= 5
            carCurrentRightOffset += 5
        car.snp.remakeConstraints { make in
            make.left.equalTo(motionObjectContainer).offset(carCurrentLeftOffset)
            make.right.equalTo(motionObjectContainer).inset(carCurrentRightOffset)
            make.bottom.equalTo(roadFrameContainer).inset(75)
            make.width.equalTo(carWidhth)
            make.height.equalTo(carHeight)
        }
        UIView.animate(withDuration: standartDuration) {
//            self.car.center.x -= 5
//            self.car.transform = self.car.transform.translatedBy(x: -5, y: 0)
            self.view.layoutIfNeeded()
            
        } completion: { _ in
            self.car.image = UIImage(named: "evoX")
        }
        self.view.layoutIfNeeded()
    }
    
    func carMoveInButtonLeftActionLinear(){
        timer = Timer.scheduledTimer(withTimeInterval: standartDuration, repeats: true) { timer in
            if self.buttonLeft.isTouchInside == true {
                UIView.animate(withDuration: self.standartDuration, delay: 0, options: .curveLinear) {
                    self.carCurrentLeftOffset -= self.xCarMotion
                    self.carCurrentRightOffset += self.xCarMotion
                    self.car.snp.remakeConstraints { make in
                        make.left.equalTo(self.motionObjectContainer).offset(self.carCurrentLeftOffset)
                        make.right.equalTo(self.motionObjectContainer).inset(self.carCurrentRightOffset)
                        make.bottom.equalTo(self.roadFrameContainer).inset(75)
                        make.width.equalTo(self.carWidhth)
                        make.height.equalTo(self.carHeight)
                    }
//                    self.car.center.x -= self.xCarMotion
//                    self.car.transform = self.car.transform.translatedBy(x: -self.xCarMotion, y: 0)
                    self.view.layoutIfNeeded()
                }
                self.view.layoutIfNeeded()
            }
        }
        timer.fire()
    }
    
    func carStop(){
        self.timer.invalidate()
//        self.car.center.x += 0
        self.car.transform = self.car.transform.translatedBy(x: 0, y: 0)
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
//            self.car.center.x += 5
            self.car.transform = self.car.transform.translatedBy(x: +5, y: 0)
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
//                    self.car.center.x += self.xCarMotion
                    self.car.transform = self.car.transform.translatedBy(x: +self.xCarMotion, y: 0)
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
        //        switch pauseController {
        //        case 1: xPositionY = imageRoad.frame.origin.y
        //        case 2: xPositionY = imageRoad2.frame.origin.y
        //        case 3: xPositionY = imageRoad3.frame.origin.y
        //        default: return
        //        }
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
    
//    MARK: Inveroment build - trees
    func createTrees(array: [String], controller: Int){
        var nameOfArray1 = [UIImageView]()
        switchController(controller: controller)
        
        let m = Int(screenHeight)
        let y = Int.random(in: 0..<m)
        let z = Int.random(in: 0..<m)
        let x = Int.random(in: 0..<array.count)
        let name = array[x]
        
        let container = UIImageView()
        let containerTwo = UIImageView()
        let containerThree = UIImageView()
        
        let viewOne = UIImageView()
        let viewTwo = UIImageView()
        let viewThree = UIImageView()
        
        nameOfArray1.append(container)
        nameOfArray1.append(containerTwo)
        nameOfArray1.append(containerThree)
        
        motionObjectContainer.addSubview(container)
        motionObjectContainer.addSubview(containerTwo)
        motionObjectContainer.addSubview(containerThree)
        
        //        motionObjectContainer.clipsToBounds = false
        leftRoadContainer.addSubview(viewOne)
        leftRoadContainer.addSubview(viewTwo)
        leftRoadContainer.addSubview(viewThree)
        
        nameOfArray1.append(viewOne)
        nameOfArray1.append(viewTwo)
        nameOfArray1.append(viewThree)
        
        viewOne.image = UIImage(named: name)
        viewTwo.image = UIImage(named: name)
        viewThree.image = UIImage(named: name)
        
        container.clipsToBounds = false
        containerTwo.clipsToBounds = false
        containerThree.clipsToBounds = false
        
        container.snp.makeConstraints { make in
            make.left.equalTo(loadNametoFunction.snp.left)
            make.bottom.equalTo(loadNametoFunction.snp.top).offset(70)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        containerTwo.snp.makeConstraints { make in
            make.left.equalTo(loadNametoFunction.snp.left)
            make.bottom.equalTo(loadNametoFunction.snp.top).inset(y)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        containerThree.snp.makeConstraints { make in
            make.left.equalTo(loadNametoFunction.snp.left)
            make.bottom.equalTo(loadNametoFunction.snp.top).inset(z)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        viewOne.snp.makeConstraints { make in
            make.center.equalTo(container)
            make.width.height.equalTo(container).multipliedBy(2.5)
        }
        viewOne.dropShadow(radius: 20)
        
        viewTwo.snp.makeConstraints { make in
            make.center.equalTo(containerTwo)
            make.width.height.equalTo(containerTwo).multipliedBy(3.0)
        }
        viewTwo.dropShadow(radius: 20)
        
        viewThree.snp.makeConstraints { make in
            make.center.equalTo(containerThree)
            make.width.height.equalTo(containerThree).multipliedBy(2.5)
        }
        viewThree.dropShadow(radius: 20)
        
        switch controller {                   //проверить работу с массивами
        case 6, 2:
            arrayStart += nameOfArray1
        case 5, 3:
            arrayStart2 += nameOfArray1
        case 4, 1:
            arrayStart3 += nameOfArray1
        default: return
        }
        
        nameOfArray1.removeAll()
    }
    
    func deleteTree(array: [UIImageView]){
        for i in array {
            if i.superview != nil {
                i.removeFromSuperview()
            }
        }
    }
    
    func createTreesRight(array: [String], controller: Int){
        switchController(controller: controller)
        var nameOfArray = [UIImageView]()
        
        let m = Int(screenHeight)
        let y = Int.random(in: 0..<m)
        let z = Int.random(in: 0..<m)
        let x = Int.random(in: 0..<array.count)
        let name = array[x]
        
        let container1 = UIImageView()
        let container2 = UIImageView()
        let container3 = UIImageView()
        
        nameOfArray.append(container1)
        nameOfArray.append(container2)
        nameOfArray.append(container3)
        
        let viewFour = UIImageView()
        let viewFive = UIImageView()
        let viewSix = UIImageView()
        
        motionObjectContainer.addSubview(container1)
        motionObjectContainer.addSubview(container2)
        motionObjectContainer.addSubview(container3)
        
        rightRoadContainer.addSubview(viewFour)
        rightRoadContainer.addSubview(viewFive)
        rightRoadContainer.addSubview(viewSix)
        
        nameOfArray.append(viewFour)
        nameOfArray.append(viewFive)
        nameOfArray.append(viewSix)
        
        viewFour.image = UIImage(named: name)
        viewFive.image = UIImage(named: name)
        viewSix.image = UIImage(named: name)
        
        container1.clipsToBounds = false
        container2.clipsToBounds = false
        container3.clipsToBounds = false
        
        container1.snp.makeConstraints { make in
            make.right.equalTo(loadNametoFunction.snp.right)
            make.bottom.equalTo(loadNametoFunction.snp.top).offset(50)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        container2.snp.makeConstraints { make in
            make.right.equalTo(loadNametoFunction.snp.right)
            make.bottom.equalTo(loadNametoFunction.snp.top).inset(y)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        container3.snp.makeConstraints { make in
            make.right.equalTo(loadNametoFunction.snp.right)
            make.bottom.equalTo(loadNametoFunction.snp.top).inset(z)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        viewFour.snp.makeConstraints { make in
            make.center.equalTo(container1)
            make.width.height.equalTo(container1).multipliedBy(2.5)
        }
        viewFour.dropShadow(radius: 20)
        
        viewFive.snp.makeConstraints { make in
            make.center.equalTo(container2)
            make.width.height.equalTo(container2).multipliedBy(3.0)
        }
        viewFive.dropShadow(radius: 20)
        
        viewSix.snp.makeConstraints { make in
            make.center.equalTo(container3)
            make.width.height.equalTo(container3).multipliedBy(2.5)
        }
        viewSix.dropShadow(radius: 20)
        
        switch controller {
        case 6, 2:                       //проверка вторых
            arrayStart += nameOfArray
        case 5, 3:
            arrayStart2 += nameOfArray
        case 4, 1:
            arrayStart3 += nameOfArray
        default: return
        }
        
        nameOfArray.removeAll()
    }
    
    func switchController(controller: Int) {
        switch controller{
        case 6, 2: loadNametoFunction = imageRoad
        case 5, 3: loadNametoFunction = imageRoad2
        case 4, 1: loadNametoFunction = imageRoad3
        
        default: return
        }
    }
    
    func globalFuncCreateTrees() {
        createTrees(array: arrayTrees, controller: pauseController)
        createTreesRight(array: arrayTrees, controller: pauseController)
    }
//    MARK: Cars - build
    func carsOnFirstScreenBeforeStart(){
//        var secondsBeforeStart = 0
//        let beforeStartGameTimer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) { timer in
//            secondsBeforeStart+=1
//        }
//        var someCar = UIImageView()
//        var changeCar = Int.random(in: 0..<arrayCarsR.count)
//        var nameC = arrayCarsR[changeCar]
//        someCar.image = UIImage(named: nameC)
//        motionObjectContainer.addSubview(someCar)
//        someCar.frame = CGRect(x: 55, y: -100, width: carWidhth, height: carHeight)
//        someCar.dropShadow(radius: 20)
//        print("work \(nameC)")
//        
//        UIView.animate(withDuration: 3) {
//            someCar.center.y += self.screenHeight+100
//        } completion: { _ in
//            someCar.removeFromSuperview()
//            print("work complete")
//        }

        
        
    }
}
