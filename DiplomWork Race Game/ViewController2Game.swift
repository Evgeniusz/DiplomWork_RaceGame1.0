//
//  ViewController2Game.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//

import UIKit
import SnapKit
import AVFAudio

class ViewController2Game: UIViewController {
    // MARK: Global Data
    var gameParametr = Parameter(name: "Player", car: 1, border: 1, timer: 0, date: "")
    let saver = SaveLoadManager()
    var recognizer = UIGestureRecognizer()
    var longTapRecognizer = UILongPressGestureRecognizer()
    var timer = Timer()
    var score: Int = 0
    var seconds = 0
    var intersectTimer = Timer()
    var timerLR = Timer()
    var timerRandomCarOne = Timer()
    var timerRandomCarTwo = Timer()
    var pauseMotionController: Int = 1
    let screenHeight = UIScreen.main.bounds.height
    let screenWidth = UIScreen.main.bounds.width
    let coeficienteOfRoadLenght: Double = 1.8                            //road lenght and speed changing (visual)
    var carWidhth = CGFloat()
    var carHeight = CGFloat()
    let textLabelsSize: CGFloat = 50
    var startCarOffsetInset = CGFloat()
    var carCurrentLeftOffset: CGFloat = 0
    var carCurrentRightOffset: CGFloat = 0
    var speedDurationForAnimation = 3.0                      //speed changing (programm)
    var durationForSpeedMotionForRotateCars: Double = 3
    var durationForAnimationHatches: Double = 3.0
    var durationForAnimationCars: Double = 3.0
    var speedCarsGlobalUseYPosition:CGFloat = 140
    var speedForHatches: CGFloat = 80
    var xCarMotionLR: CGFloat = 20                           //long cornering change
    var standartAnimationDuration: Double = 0.3
    var standartOffsetInset: CGFloat = 45
    var standartOffsetButtonsSustem: CGFloat = 16
    var buttonsStandartOffsetInset: CGFloat = 50
    let standartOfsetInsetForLabels: CGFloat = 25
    var shadowsForTreesRadius: CGFloat = 20
    var shadowsForCarsAndOth: CGFloat = 10
    var loadNameRoadToMotionFunction = UIImageView()
    var arrayStartLoadTrees: [UIImageView] = []
    var arrayStartLoadTrees2: [UIImageView] = []
    var arrayStartLoadTrees3: [UIImageView] = []
    var arrayObjectsOnRoad: [UIImageView] = []
    var arrayObjectsOnRoad2: [UIImageView] = []
    var arrayObjectsOnRoad3: [UIImageView] = []
    var arrayTreesImagesNames: [String] = ["tree","tree2","tree3"]
    var arrayCarsImagesNames: [String] = ["ferarri", "bmwM1", "evoX"]
    var arrayBigCarsRotateImagesNames: [String] = ["bigCar", "bigCar1", "bigCar2", "bigCar3"]
    var arrayCarsR: [String] = ["ferarriR", "bmwM1R", "evoXR"]
    var arayBigCarsRotate: [String] = ["bigCarR", "bigCarR1", "bigCarR2", "bigCarR3"]
    var nameCarBySwitch = String()
    var resultPoints = Int()
    var currentPlayResult = "zero"
    let borderScreenLineRight = UIView()
    let borderScreenLineLeft = UIView()
    var dimensionsWidthHolesAndHatchesImages = 80
    var dimensionsHeightHolesAndHathcesImages = 50
    var minimaizerForIntersectionsHolesAndHatchesFrames = 10
    var motionAnimatorSceneOne: UIViewPropertyAnimator?      //
    var motionAnimatorSceneTwo: UIViewPropertyAnimator?     //
    var motionAnimatorSceneThree: UIViewPropertyAnimator?     //
    var motionAnimatorCarOne: UIViewPropertyAnimator?
    var motionAnimatorCarTwo: UIViewPropertyAnimator?
    var motionAnimatorHole: UIViewPropertyAnimator?
    var motionAnimatorHatch: UIViewPropertyAnimator?
    var motionAnimatorBigCar: UIViewPropertyAnimator?
    var someCarForRandomCarsInGame: UIImageView?
    var someCarFrameForIntersects1: UIView?
    var someCarForRandomCarsInGame2: UIImageView?
    var someCarFrameForIntersects2: UIView?
    var playerCarSound: AVAudioPlayer?
    var playerCarCrash: AVAudioPlayer?
    var playerWizg: AVAudioPlayer?
    var playerWizgLongRotate: AVAudioPlayer?
    
    let currentDate: String = {
        let date = Date()
        let formatter = DateFormatter()
        formatter.dateFormat = "MMM d/yy HH:mm"
        formatter.locale = Locale.current
        let string = formatter.string(from: date)
        return string
    }()
    //MARK: buttons and views autlets
    
    private let backButton: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("< Back".localized, for: .normal)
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
        return object
    }()
    
    private let rightRoadContainer: UIImageView = {
        let object = UIImageView()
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
    
    private let scoreLabel: UILabel = {
        let label = UILabel()
        label.textColor = .white
        label.backgroundColor = .clear
        label.font = .systemFont(ofSize: 30, weight: .bold)
        label.numberOfLines = 0
        return label
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        firstStart()
    }
    
    override var prefersStatusBarHidden: Bool {
        return true
    }
    
    func firstStart(){
        checkCarDimensions()
        startGame()
        driveButtonsVision()
        buttonLeftAction()
        buttonRightAction()
        loadData()             //here no data in first start
        speedGameChange()
    }
    //    MARK: Start screen build
    
    func startGame(){
        forRecordsSaveFunctionLoadData()
        visualMainViewsBuild()
        imagesNaming()
        buttonStartAction()
        mainConstrainsBuildForStartScreen()
        buttonBackAction()
        carsOnFirstScreenBeforeStart()
        carsOnFirstScreenBeforeStart2()
        scoreLabel.isHidden = true
    }
    
    func forRecordsSaveFunctionLoadData(){
        //        let data = saver.load(for: Keys.result)
        saver.saveSwitch(for: currentPlayResult)
    }
    
    func visualMainViewsBuild(){
        view.backgroundColor = .white
        view.addSubview(roadFrameContainer)
        view.addSubview(motionObjectContainer)
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.addSubview(imageRoad3)
        motionObjectContainer.addSubview(car)
        motionObjectContainer.addSubview(leftRoadContainer)
        motionObjectContainer.addSubview(rightRoadContainer)
        view.addSubview(scoreLabel)                                //here score label
        view.addSubview(buttonStart)
        view.addSubview(buttonLeft)
        view.addSubview(buttonRight)
        view.addSubview(timerLabel)
        view.addSubview(backButton)
        motionObjectContainer.addSubview(borderScreenLineLeft)
        motionObjectContainer.addSubview(borderScreenLineRight)
        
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
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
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
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
        }
        
        carCurrentLeftOffset = startCarOffsetInset+40 // проба перемещений через констрейнтс из за лэйаут бага
        carCurrentRightOffset = startCarOffsetInset+60
        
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
            make.width.equalTo(buttonsStandartOffsetInset)
        }
        
        rightRoadContainer.snp.makeConstraints { make in
            make.right.top.bottom.equalToSuperview()
            make.width.equalTo(leftRoadContainer.snp.width)
        }
        
        borderScreenLineLeft.snp.makeConstraints { make in
            make.right.equalTo(leftRoadContainer.snp.left)
            make.height.equalTo(leftRoadContainer)
            make.width.equalTo(5)
        }
        borderScreenLineRight.snp.makeConstraints { make in
            make.left.equalTo(rightRoadContainer.snp.right)
            make.height.width.equalTo(borderScreenLineLeft)
        }
        
        scoreLabel.snp.makeConstraints { make in
            make.centerX.equalToSuperview()
            make.top.equalToSuperview().offset(buttonsStandartOffsetInset)
        }
        
        //        MARK: First screen inveroment build, static - not animation
        pauseMotionController = 6
        createTrees(array: arrayTreesImagesNames, controller: pauseMotionController)
        createTreesRight(array: arrayTreesImagesNames, controller: pauseMotionController)
        createBordersLeft(controller: pauseMotionController)
        createBordersRight(controller: pauseMotionController)
        
        pauseMotionController = 5
        createTrees(array: arrayTreesImagesNames, controller: pauseMotionController)
        createTreesRight(array: arrayTreesImagesNames, controller: pauseMotionController)
        createBordersLeft(controller: pauseMotionController)
        createBordersRight(controller: pauseMotionController)
        
        pauseMotionController = 4
        createTrees(array: arrayTreesImagesNames, controller: pauseMotionController)
        createTreesRight(array: arrayTreesImagesNames, controller: pauseMotionController)
        createBordersLeft(controller: pauseMotionController)
        createBordersRight(controller: pauseMotionController)
    }
    
    override func viewDidAppear(_ animated: Bool) {
        super.viewDidAppear(animated)
        car.dropShadow(radius: shadowsForCarsAndOth)
        car.roundCorners(radius: xCarMotionLR)
        firstStartShadows()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        linkToDropShadowTryWhyNoy(controller: pauseMotionController)
    }
    
    func linkToDropShadowTryWhyNoy(controller: Int){
        switch controller {
        case 6, 2:
            for objects in arrayStartLoadTrees {
                objects.dropShadow(radius: shadowsForTreesRadius)
            }
        case 5, 3:
            for object in arrayStartLoadTrees2 {
                object.dropShadow(radius: shadowsForTreesRadius)
            }
        case 4, 1:
            for objec in arrayStartLoadTrees3 {
                objec.dropShadow(radius: shadowsForTreesRadius)
            }
        default: return
        }
    }
    
    func firstStartShadows(){
        for objects in arrayStartLoadTrees {
            objects.dropShadow(radius: shadowsForTreesRadius)
        }
        for object in arrayStartLoadTrees2 {
            object.dropShadow(radius: shadowsForTreesRadius)
        }
        for objec in arrayStartLoadTrees3 {
            objec.dropShadow(radius: shadowsForTreesRadius)
        }
    }
    
    func driveButtonsVision(){
        buttonLeft.isHidden = true
        buttonRight.isHidden = true
    }
    //    MARK: Road animation block
    

    func motion(){     //Try Work with Motion Animator
            pauseMotionController = 1
            bigCarsBuildThirdVar(controller: pauseMotionController)
            roadFrameContainer.bringSubviewToFront(imageRoad)
            roadFrameContainer.sendSubviewToBack(imageRoad3)
            imageRoad.snp.remakeConstraints { make in
                make.width.equalTo(roadFrameContainer.snp.width)
                make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
                make.top.equalTo(roadFrameContainer.snp.bottom)
            }
    
        motionAnimatorSceneOne = UIViewPropertyAnimator (duration: speedDurationForAnimation, curve: .linear) {
                self.view.layoutIfNeeded()
            }
                motionAnimatorSceneOne?.addCompletion { _ in
                self.motion2()
                self.deleteTreeOrBorder(array: self.arrayStartLoadTrees)
                self.arrayStartLoadTrees.removeAll()
                self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad)
                self.arrayObjectsOnRoad.removeAll()
                self.globalFuncCreateTreesAndBorders()
            }
        motionAnimatorSceneOne?.startAnimation()
        }

    func motion2(){
        pauseMotionController = 6
        imageRoad.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad2)
        imageRoad2.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad)
        roadFrameContainer.sendSubviewToBack(imageRoad)
        imageRoad.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad3.snp.top).inset(standartOffsetInset)
        }
        
        self.motion3()
    }
    
    func motion3(){   //try work with motion animator
        pauseMotionController = 2
        bigCarsBuildThirdVar(controller: pauseMotionController)
        roadFrameContainer.bringSubviewToFront(imageRoad2)
        imageRoad2.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        motionAnimatorSceneTwo = UIViewPropertyAnimator(duration: speedDurationForAnimation, curve: .linear) {
            self.view.layoutIfNeeded()
        }
        motionAnimatorSceneTwo?.addCompletion { _ in                                                                 //изменения в попытке остановить анимацию 6 - проверка контроллера
            self.motion4()
            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees2)
            self.arrayStartLoadTrees2.removeAll()
            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad2)
            self.arrayObjectsOnRoad2.removeAll()
            self.globalFuncCreateTreesAndBorders()
        }
        motionAnimatorSceneTwo?.startAnimation()
    }
    
    func motion4(){
        pauseMotionController = 5
        imageRoad2.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad3)
        
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad2)
        roadFrameContainer.sendSubviewToBack(imageRoad2)
        imageRoad2.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad.snp.top).inset(standartOffsetInset)
        }
        
        
        self.motion5()
    }
    
    func motion5(){                                                  // try with motion Animations
        roadFrameContainer.bringSubviewToFront(imageRoad3)
        pauseMotionController = 3
        imageRoad3.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.top.equalTo(roadFrameContainer.snp.bottom)
        }
        
        motionAnimatorSceneThree = UIViewPropertyAnimator(duration: speedDurationForAnimation, curve: .linear) {
            self.view.layoutIfNeeded()
        }
        motionAnimatorSceneThree?.addCompletion { [weak self] _ in
            guard let self = self else {return}
            self.motion6()
            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees3)
            self.arrayStartLoadTrees3.removeAll()
            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad3)
            self.arrayObjectsOnRoad3.removeAll()
            self.globalFuncCreateTreesAndBorders()
        }
        motionAnimatorSceneThree?.startAnimation()
    }
    
    func motion6(){
        pauseMotionController = 6
        imageRoad3.removeFromSuperview()
        roadFrameContainer.bringSubviewToFront(imageRoad)
        
        imageRoad.snp.remakeConstraints { make in
            make.width.equalTo(roadFrameContainer.snp.width)
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.centerY.equalTo(roadFrameContainer.snp.centerY)
        }
        roadFrameContainer.addSubview(imageRoad3)
        roadFrameContainer.sendSubviewToBack(imageRoad3)
        imageRoad3.snp.makeConstraints { make in
            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
            make.width.equalTo(roadFrameContainer)
            make.bottom.equalTo(imageRoad2.snp.top).inset(standartOffsetInset)
        }
        
        self.motion()
    }
    
    // MARK: buttons actions with recognizers
    func buttonStartAction(){
        let action = UIAction{_ in
            self.intersectTimerOn()
            self.motion()
            self.buttonStart.isHidden = true
            self.buttonLeft.isHidden = false
            self.buttonRight.isHidden = false
            self.timerLabelCounter(secondsGlobal: self.seconds)
            self.durationForSpeedMotionForRotateCars -= 1      //adding speed
        }
        buttonStart.addAction(action, for: .touchUpInside)
    }
    //    MARK: "Left" block of code - left direction
    func buttonLeftAction(){
        let action = UIAction{_ in
            self.carMoveInButtonLeftAction()
        }
        buttonLeft.addAction(action, for: .touchUpInside)
        longTapRecognizer = UILongPressGestureRecognizer(target: self, action: #selector(recognizedLongTap))
        longTapRecognizer.minimumPressDuration = 0.5
        buttonLeft.addGestureRecognizer(longTapRecognizer)
    }
    
    func carMoveInButtonLeftAction(){
        playerRotateSound()
        car.image = UIImage(named: "\(nameCarBySwitch)Left")
        carCurrentLeftOffset -= 5
        carCurrentRightOffset += 5
        car.snp.remakeConstraints { make in
            make.left.equalTo(motionObjectContainer).offset(carCurrentLeftOffset)
            make.right.equalTo(motionObjectContainer).inset(carCurrentRightOffset)
            make.bottom.equalTo(roadFrameContainer).inset(75)
            make.width.equalTo(carWidhth)
            make.height.equalTo(carHeight)
        }
        
        //        print("\(car.frame.origin.x)")  maby bug in 5x LR print equal data??
        UIView.animate(withDuration: standartAnimationDuration) {
            //            self.car.center.x -= 5
            //            self.car.transform = self.car.transform.translatedBy(x: -5, y: 0)
            self.view.layoutIfNeeded()
            
        } completion: { _ in
            self.car.image = UIImage(named: "\(self.nameCarBySwitch)")
        }
        self.view.layoutIfNeeded()
    }
    
    func carMoveInButtonLeftActionLinear(){
        playerLongRotateSound()
        timerLR = Timer.scheduledTimer(withTimeInterval: standartAnimationDuration, repeats: true) {[weak self] timer in    // one more
            guard let self = self else {return}
            if self.buttonLeft.isTouchInside == true {
                UIView.animate(withDuration: self.standartAnimationDuration, delay: 0, options: .curveLinear) {
                    self.carCurrentLeftOffset -= self.xCarMotionLR
                    self.carCurrentRightOffset += self.xCarMotionLR
                    self.car.snp.remakeConstraints { make in
                        make.left.equalTo(self.motionObjectContainer).offset(self.carCurrentLeftOffset)
                        make.right.equalTo(self.motionObjectContainer).inset(self.carCurrentRightOffset)
                        make.bottom.equalTo(self.roadFrameContainer).inset(75)
                        make.width.equalTo(self.carWidhth)
                        make.height.equalTo(self.carHeight)
                    }
                    //                    self.car.center.x -= self.xCarMotion                                                  //поворачивает и так
                    //                    self.car.transform = self.car.transform.translatedBy(x: -self.xCarMotion, y: 0)       // и так
                    self.view.layoutIfNeeded()
                }
                self.view.layoutIfNeeded()
            }
        }
        timerLR.fire()
    }
    
    func carStop(){
        self.timerLR.invalidate()
        //        self.car.center.x += 0                                              //режим для остановки без пинга через frame
        //        self.car.transform = self.car.transform.translatedBy(x: 0, y: 0)
        self.view.layoutIfNeeded()
    }
    
    @objc func recognizedLongTap(_ gesture: UILongPressGestureRecognizer){
        switch gesture.state {
        case .began:
            self.carMoveInButtonLeftActionLinear()
            car.image = UIImage(named: "\(nameCarBySwitch)Left")
        case .ended, .cancelled, .failed, .changed:
            self.carStop()
            self.car.image = UIImage(named: "\(nameCarBySwitch)")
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
        playerRotateSound()
        car.image = UIImage(named: "\(nameCarBySwitch)Right")
        UIView.animate(withDuration: standartAnimationDuration) {
            //            self.car.center.x += 5
            self.car.transform = self.car.transform.translatedBy(x: +5, y: 0)
            //            print("\(self.car.frame.origin.x)")   once again try - seems like bag
        } completion: { _ in
            self.car.image = UIImage(named: "\(self.nameCarBySwitch)")
        }
    }
    
    @objc func recognizerLongTapRight(_ recognizer: UILongPressGestureRecognizer){
        switch recognizer.state {
        case .possible, .began :
            self.carMoveInButtonRightActionLinear()
            self.car.image = UIImage(named: "\(nameCarBySwitch)Right")
        case .changed, .ended, .cancelled, .failed:
            self.carStop()
            self.car.image = UIImage(named: "\(nameCarBySwitch)")
        default:
            break
        }
    }
    
    func carMoveInButtonRightActionLinear(){
        playerLongRotateSound()
        timerLR = Timer.scheduledTimer(withTimeInterval: standartAnimationDuration, repeats: true) { [weak self] timer in   // one more
            guard let self = self else { return }
            if self.buttonRight.isTouchInside {
                UIView.animate(withDuration: self.standartAnimationDuration, delay: 0, options: .curveLinear) {
                    //                    self.car.center.x += self.xCarMotion
                    self.car.transform = self.car.transform.translatedBy(x: +self.xCarMotionLR, y: 0)
                }
                self.view.layoutIfNeeded()
            }
        }
        timerLR.fire()
    }
    //    MARK: Timer - dont forget to invalidate()
    func timerLabelCounter(secondsGlobal: Int){
        let shadow = NSShadow()
        shadow.shadowOffset = CGSize(width: 5, height: 5)
        shadow.shadowColor = UIColor.black
        shadow.shadowBlurRadius = shadowsForCarsAndOth
        
        let atributesForSeconds: [NSAttributedString.Key: Any] = [
            .shadow: shadow,
            .foregroundColor: UIColor.white,
            .font: UIFont.systemFont(ofSize: textLabelsSize)        ]
        let atributedString = NSMutableAttributedString(string: "\(seconds)", attributes: atributesForSeconds)
        timerLabel.attributedText = atributedString
        
        timer = Timer.scheduledTimer(withTimeInterval: 1, repeats: true) {[weak self] timer in              // one more
            guard let self = self else {return}
            seconds += 1
            self.timerLabel.text = "\(self.seconds)"
        }
        timer.fire()
        view.layoutIfNeeded()
        
    }
    
    //MARK: Work with closure
    func buttonBackAction(){
        let action = UIAction {_ in
            self.alertBackPause("Pause".localized, "Wait for you".localized, returnHandlerAction: {
                self.backToGame()
            }, quitActionHandler:  {
                self.saveData()
                self.navigationController?.popViewController(animated: true)
                self.stopGame()
            })
            self.pause()
        }
        backButton.addAction(action, for: .touchUpInside)
    }
//    MARK: Block pause stop ANIMATION
        func pause () {
            self.motionAnimatorSceneOne?.pauseAnimation()
            self.motionAnimatorSceneTwo?.pauseAnimation()
            self.motionAnimatorSceneThree?.pauseAnimation()
            self.motionAnimatorHatch?.pauseAnimation()
            self.motionAnimatorHole?.pauseAnimation()
            self.motionAnimatorCarOne?.pauseAnimation()
            self.motionAnimatorCarTwo?.pauseAnimation()
            self.motionAnimatorBigCar?.pauseAnimation()
            self.timerRandomCarOne.invalidate()
            self.timerRandomCarTwo.invalidate()
            timer.invalidate()
            timerLabel.text = "\(seconds)"
        }
    
    func stopGame() {
        self.timer.invalidate()
        self.intersectTimer.invalidate()
        self.timerRandomCarOne.invalidate()
        self.timerRandomCarTwo.invalidate()
        self.motionAnimatorSceneOne?.stopAnimation(true)
        self.motionAnimatorSceneTwo?.stopAnimation(true)
        self.motionAnimatorSceneThree?.stopAnimation(true)
        self.motionAnimatorHatch?.stopAnimation(true)
        self.motionAnimatorHole?.stopAnimation(true)
        self.motionAnimatorCarOne?.stopAnimation(true)
        self.motionAnimatorCarTwo?.stopAnimation(true)
        self.motionAnimatorBigCar?.stopAnimation(true)
    }
    
    func backToGame(){
        self.motionAnimatorSceneOne?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorSceneTwo?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorSceneThree?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorHatch?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorHole?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorCarOne?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorCarTwo?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.motionAnimatorBigCar?.continueAnimation(withTimingParameters: nil, durationFactor: 0)
        self.timerLabelCounter(secondsGlobal: seconds)
        carsOnFirstScreenBeforeStart()
        carsOnFirstScreenBeforeStart2()
    }
    
    // MARK: Enviroment build -> "EnvB"
    
    // MARK: EnvB - 1. trees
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
            make.left.equalTo(loadNameRoadToMotionFunction.snp.left)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).offset(70)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        containerTwo.snp.makeConstraints { make in
            make.left.equalTo(loadNameRoadToMotionFunction.snp.left)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).inset(y)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        containerThree.snp.makeConstraints { make in
            make.left.equalTo(loadNameRoadToMotionFunction.snp.left)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).inset(z)
            make.height.width.equalTo(leftRoadContainer.snp.width)
        }
        
        viewOne.snp.makeConstraints { make in
            make.center.equalTo(container)
            make.width.height.equalTo(container).multipliedBy(2.5)
        }
        
        viewTwo.snp.makeConstraints { make in
            make.center.equalTo(containerTwo)
            make.width.height.equalTo(containerTwo).multipliedBy(3.0)
        }
        
        viewThree.snp.makeConstraints { make in
            make.center.equalTo(containerThree)
            make.width.height.equalTo(containerThree).multipliedBy(2.5)
        }
        
        switch controller {                   //проверить работу с массивами
        case 6, 2:
            arrayStartLoadTrees += nameOfArray1
        case 5, 3:
            arrayStartLoadTrees2 += nameOfArray1
        case 4, 1:
            arrayStartLoadTrees3 += nameOfArray1
        default: return
        }
        
        nameOfArray1.removeAll()
    }
    
    func deleteTreeOrBorder(array: [UIImageView]){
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
            make.right.equalTo(loadNameRoadToMotionFunction.snp.right)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).offset(50)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        container2.snp.makeConstraints { make in
            make.right.equalTo(loadNameRoadToMotionFunction.snp.right)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).inset(y)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        container3.snp.makeConstraints { make in
            make.right.equalTo(loadNameRoadToMotionFunction.snp.right)
            make.bottom.equalTo(loadNameRoadToMotionFunction.snp.top).inset(z)
            make.height.width.equalTo(rightRoadContainer.snp.width)
        }
        
        viewFour.snp.makeConstraints { make in
            make.center.equalTo(container1)
            make.width.height.equalTo(container1).multipliedBy(2.5)
        }
        
        viewFive.snp.makeConstraints { make in
            make.center.equalTo(container2)
            make.width.height.equalTo(container2).multipliedBy(3.0)
        }
        
        viewSix.snp.makeConstraints { make in
            make.center.equalTo(container3)
            make.width.height.equalTo(container3).multipliedBy(2.5)
        }
        
        switch controller {
        case 6, 2:                       //проверка вторых
            arrayStartLoadTrees += nameOfArray
        case 5, 3:
            arrayStartLoadTrees2 += nameOfArray
        case 4, 1:
            arrayStartLoadTrees3 += nameOfArray
        default: return
        }
        
        nameOfArray.removeAll()
    }
    
    func switchController(controller: Int) {
        switch controller{
        case 6, 2: loadNameRoadToMotionFunction = imageRoad
        case 5, 3: loadNameRoadToMotionFunction = imageRoad2
        case 4, 1: loadNameRoadToMotionFunction = imageRoad3
            
        default: return
        }
    }
    
    func globalFuncCreateTreesAndBorders() {
        if gameParametr.border == 2 {
            createRoadHatchBorder()
        } else if gameParametr.border == 3 {
            createAllRoadBorders()
        }
        speedGameChange()
        createTrees(array: arrayTreesImagesNames, controller: pauseMotionController)
        createTreesRight(array: arrayTreesImagesNames, controller: pauseMotionController)
        createBordersLeft(controller: pauseMotionController)
        createBordersRight(controller: pauseMotionController)
    }
    
    
    // MARK: EnvB - 2. Borders
    
    func createBordersLeft(controller: Int){
        var nameOfArray = [UIImageView]()
        switchController(controller: controller)
        let yOffset = Int.random(in: 0...350)
        if yOffset <= 250 {
            let border = UIImageView()
            border.image = UIImage(named: "border")
            nameOfArray.append(border)
            
            motionObjectContainer.addSubview(border)
            motionObjectContainer.sendSubviewToBack(border)
            border.dropShadow(radius: shadowsForCarsAndOth)
            border.snp.makeConstraints { make in
                make.top.equalTo(loadNameRoadToMotionFunction.snp.top).offset(yOffset)
                make.left.equalTo(leftRoadContainer.snp.right)
                make.width.equalTo(10)
                make.height.equalTo(screenHeight/2)
            }
            switch controller {
            case 6, 2:
                arrayObjectsOnRoad += nameOfArray
            case 5, 3:
                arrayObjectsOnRoad2 += nameOfArray
            case 4, 1:
                arrayObjectsOnRoad3 += nameOfArray
            default: return
            }
            
            nameOfArray.removeAll()
            
        }
    }
    
    func createBordersRight(controller: Int){
        var nameOfArray = [UIImageView]()
        
        switchController(controller: controller)
        let yOffset = Int.random(in: 0...300)
        if yOffset <= 200 {
            let border = UIImageView()
            nameOfArray.append(border)
            border.image = UIImage(named: "border")
            motionObjectContainer.addSubview(border)
            motionObjectContainer.sendSubviewToBack(border)
            border.dropShadow(radius: shadowsForCarsAndOth)
            border.snp.makeConstraints { make in
                make.top.equalTo(loadNameRoadToMotionFunction.snp.top).offset(yOffset)
                make.right.equalTo(rightRoadContainer.snp.left)
                make.width.equalTo(10)
                make.height.equalTo(screenHeight/2)
            }
            switch controller {
            case 6, 2:
                arrayObjectsOnRoad += nameOfArray
            case 5, 3:
                arrayObjectsOnRoad2 += nameOfArray
            case 4, 1:
                arrayObjectsOnRoad3 += nameOfArray
            default: return
            }
            nameOfArray.removeAll()
        }
        
    }
    // MARK: EnvB - 3.holes & hatches
    func createRoadHatchBorder(){
        let hatch = UIImageView()
        let hatchVisionOtherLayer = UIImageView()//
        
        let x = Int.random(in: 55...250)
        let y = 100
        let chance = Int.random(in: 0...9)
        if chance%2 == 0 {
            hatch.frame = CGRect(x: x+minimaizerForIntersectionsHolesAndHatchesFrames/2, y: -y, width: dimensionsWidthHolesAndHatchesImages-minimaizerForIntersectionsHolesAndHatchesFrames, height: dimensionsHeightHolesAndHathcesImages-minimaizerForIntersectionsHolesAndHatchesFrames)
            motionObjectContainer.addSubview(hatch)
            hatchVisionOtherLayer.frame = CGRect(x: x, y: -y, width: dimensionsWidthHolesAndHatchesImages, height: dimensionsHeightHolesAndHathcesImages) //
            hatchVisionOtherLayer.image = UIImage(named: "barrierHole")//
//            hatch.image = UIImage(named: "barrierHole")
            roadFrameContainer.addSubview(hatchVisionOtherLayer)
//            roadFrameContainer.sendSubviewToBack(hatch)
        }
        
        motionAnimatorHatch = UIViewPropertyAnimator(duration: durationForAnimationHatches, curve: .linear) {
            hatch.center.y += self.screenHeight+self.speedCarsGlobalUseYPosition
            hatchVisionOtherLayer.center.y = hatch.center.y //+= self.screenHeight+140
        }
        motionAnimatorHatch?.addCompletion { _ in
            hatch.removeFromSuperview()
            hatchVisionOtherLayer.removeFromSuperview()
        }
        motionAnimatorHatch?.startAnimation()
    }
    
    func createAllRoadBorders(){    //wtf - ALWAYS LOOK ON FUNCTION NAME BEFORE
        createRoadHatchBorder()
        let hole = UIView()
        let holeVisionOnOtherLayer = UIImageView()
        let x = Int.random(in: 10...250)
        let y = 100
        let chance = Int.random(in: 0...30)
        if chance%2 == 1 {
            hole.frame = CGRect(x: x+minimaizerForIntersectionsHolesAndHatchesFrames/2, y: -y, width: dimensionsWidthHolesAndHatchesImages-minimaizerForIntersectionsHolesAndHatchesFrames, height: dimensionsHeightHolesAndHathcesImages-minimaizerForIntersectionsHolesAndHatchesFrames)//now code which duplicate frames in two containers, try, why not
            holeVisionOnOtherLayer.frame = CGRect(x: x, y: -y, width: dimensionsWidthHolesAndHatchesImages-10, height: dimensionsHeightHolesAndHathcesImages-5)
            holeVisionOnOtherLayer.image = UIImage(named: "hole")
            motionObjectContainer.addSubview(hole)
            roadFrameContainer.addSubview(holeVisionOnOtherLayer)
//            motionObjectContainer.sendSubviewToBack(hole)
            motionAnimatorHole = UIViewPropertyAnimator(duration: durationForAnimationHatches, curve: .linear) {
                hole.center.y += self.screenHeight+self.speedCarsGlobalUseYPosition
                holeVisionOnOtherLayer.center.y = hole.center.y
            }
            motionAnimatorHole?.addCompletion { _ in
                hole.removeFromSuperview()
            }
        }
        motionAnimatorHole?.startAnimation()
    }
    
    //    MARK: Cars - build
    func carsOnFirstScreenBeforeStart(){
        
        var secondsBeforeStart = 0
        let someCar = UIImageView()
        let timeInterval = Double.random(in: 2...6)
            timerRandomCarOne = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: true) {[weak self] timer in   // one more try
            guard let self = self else {return}
            secondsBeforeStart+=1
            if secondsBeforeStart % 2 == 0 && someCarForRandomCarsInGame == nil && motionAnimatorCarOne == nil{
                let changeCar = Int.random(in: 0..<self.arrayCarsR.count)
                let nameC = self.arrayCarsR[changeCar]
                someCar.image = UIImage(named: nameC)
                self.motionObjectContainer.addSubview(someCar)
                self.motionObjectContainer.sendSubviewToBack(someCar)
                someCar.frame = CGRect(x: 50, y: -100, width: self.carWidhth, height: self.carHeight)
                someCarForRandomCarsInGame = someCar
                someCar.dropShadow(radius: self.shadowsForCarsAndOth)
                 
                motionAnimatorCarOne = UIViewPropertyAnimator (duration: durationForAnimationCars, curve: .linear) {
                someCar.center.y += self.screenHeight+self.speedCarsGlobalUseYPosition   //100 replace with global 140
                }
                motionAnimatorCarOne?.addCompletion { _ in
                    someCar.removeFromSuperview()
                    self.someCarForRandomCarsInGame = nil
                    self.motionAnimatorCarOne = nil
                }
                motionAnimatorCarOne?.startAnimation()
            }
            
        }
        timerRandomCarOne.fire()
       
    }
    
    func carsOnFirstScreenBeforeStart2(){
        
        var secondsBeforeStart2 = 0
        let timeInterval = Double.random(in: 2...5)
        let someCar = UIImageView()
            timerRandomCarTwo = Timer.scheduledTimer(withTimeInterval: timeInterval, repeats: true) { [weak self] timer in    //поптыка с таймерами
            guard let self = self else {return}
            secondsBeforeStart2 += 1
            if secondsBeforeStart2 % 2 == 1 && someCarForRandomCarsInGame2 == nil && motionAnimatorCarTwo == nil{
                
                let changeCar = Int.random(in: 0..<self.arrayCarsR.count)
                let nameC = self.arrayCarsR[changeCar]
                someCar.image = UIImage(named: nameC)
                self.motionObjectContainer.addSubview(someCar)
                someCar.frame = CGRect(x: 125, y: -100, width: self.carWidhth-5, height: self.carHeight)
                someCarForRandomCarsInGame2 = someCar
                someCar.dropShadow(radius: self.shadowsForCarsAndOth)
                
                motionAnimatorCarTwo = UIViewPropertyAnimator (duration: durationForAnimationCars, curve: .linear) {
                    someCar.center.y += self.screenHeight+self.speedCarsGlobalUseYPosition //100 replace with global 140
                }
                motionAnimatorCarTwo?.addCompletion { _ in
                    someCar.removeFromSuperview()
                    self.someCarForRandomCarsInGame2 = nil
                    self.motionAnimatorCarTwo = nil
                }
                motionAnimatorCarTwo?.startAnimation()
            }
        }
        timerRandomCarTwo.fire()
    }
    //MARK: Try to build big Car
    func bigCarsBuildThirdVar(controller: Int){
        let bigCar = UIView()
        let bigCarOnOtherLayer = UIImageView()
        var x = 215 //Int.random(in: 200...300)
        let xLeftLine = Int(screenWidth/2)+12
        let xRightLine = Int(screenWidth/2)+Int(screenWidth/5)
        var nameOfBigCar = ""
        if controller%2 == 0 {
            nameOfBigCar = "bigCar"
            x = xLeftLine
        } else {
            nameOfBigCar = "bigCar1"
            x = xRightLine
        }
        let y = Int.random(in: 50...100)
        let chance = Int.random(in: 0...30)
        if chance%2 == 1 {
            motionObjectContainer.addSubview(bigCarOnOtherLayer)
            roadFrameContainer.addSubview(bigCar)
            bigCar.frame = CGRect(x: x, y: -y, width: Int(50), height: Int(150))
            bigCarOnOtherLayer.frame = CGRect(x: x, y: -y, width: Int(55), height: Int(175))
            bigCarOnOtherLayer.contentMode = .scaleAspectFill
            bigCarOnOtherLayer.image = UIImage(named: nameOfBigCar)
            
            motionAnimatorBigCar = UIViewPropertyAnimator(duration: durationForSpeedMotionForRotateCars, curve: .linear) {
                bigCar.center.y += self.screenHeight+self.speedCarsGlobalUseYPosition
                bigCarOnOtherLayer.center.y = bigCar.center.y
            }
            motionAnimatorBigCar?.addCompletion { _ in
                bigCar.removeFromSuperview()
                bigCarOnOtherLayer.removeFromSuperview()
            }
        }
        motionAnimatorBigCar?.startAnimation()
    }
    //    MARK: LOAD data function
    func loadData(){
        guard let data = saver.loadDefaults() else {
            car.image = UIImage(named: "evoX")
            gameParametr.car = 3
            gameParametr.border = 1
            nameCarBySwitch = arrayCarsImagesNames[2]
            return }
        gameParametr = Parameter(name: data.name, car: data.car, border: data.border, timer: data.timer, date:data.date)
        
        if data.car == 3 {
            car.image = UIImage(named: "evoX")
            nameCarBySwitch = arrayCarsImagesNames[2]
        } else if data.car == 2 {
            car.image = UIImage(named: "bmwM1")
            nameCarBySwitch = arrayCarsImagesNames[1]
        } else if data.car == 1 {
            car.image = UIImage(named: "ferarri")
            nameCarBySwitch = arrayCarsImagesNames[0]
        } else {
            return
        }
    }
    
    func saveData(){
        gameParametr.timer = seconds
        gameParametr.date = currentDate
        saver.saveDefaults(gameParametr)
    }
    
   
    // MARK: Intersects Method
    func intersectsObjects() {
        for views in motionObjectContainer.subviews {
            if views === car {continue}
            if views === leftRoadContainer || views === rightRoadContainer {continue}
            let viewFrame = views.layer.presentation()?.frame ?? views.frame
            let thinObject = views.frame.width < 20
            let carCollisionFrame = viewFrame.insetBy(dx: 10, dy: 10)
            let carGeneralColisionFrame = car.frame.insetBy(dx: 10, dy: 10)
            let carBoldFrameForIntersectsForScoresCount = car.frame.offsetBy(dx: 20, dy: 20)  // method which made unvisual borders of car
            if thinObject {
                if carGeneralColisionFrame.intersects(viewFrame){
                    intersectionAllert()
                    intersectTimer.invalidate()
                    buttonLeft.isEnabled = false
                    buttonRight.isEnabled = false
                    self.scoreLabel.isHidden = false
                    self.scoreLabel.text = "Total Score: ".localized + "\(self.seconds)"
                }
            } else if carGeneralColisionFrame.intersects(carCollisionFrame) {
                print ("cтолкнулся с \(views)") //проверка метода интерсектс
                intersectionAllert()
                intersectTimer.invalidate()
                buttonLeft.isEnabled = false
                buttonRight.isEnabled = false
                self.scoreLabel.isHidden = false
                self.scoreLabel.text = "Total Score: ".localized + "\(self.seconds)"
            }
            if carBoldFrameForIntersectsForScoresCount.intersects(viewFrame) {    //count scores
                score += 1
            }
            
        }
    }
    
   
    
    func intersectTimerOn(){
        audioPlay()
        intersectTimer = Timer.scheduledTimer(withTimeInterval: 0.1, repeats: true) {[weak self] intersectTimer in
            guard let self = self else {return}
            self.intersectsObjects()
        }
        intersectTimer.fire()
    }
    
    func intersectionAllert() {
        playerCrashAudio()
        self.saveData()
        self.pause()
        DispatchQueue.main.asyncAfter(deadline: .now()) {
            self.playerCarSound?.stop()
        }
        self.allertIntersection("You says you anderstand this theme".localized, restartButton: {
            self.stopGame()
            self.restartGame()
            }, mainMenuButton: {
                self.stopGame()
                self.navigationController?.popToRootViewController(animated: true)
            } )
    }
    
    func restartGame(){
        let newVC = ViewController2Game()
        navigationController?.pushViewController(newVC, animated: false)
    }
    
    func speedGameChange(){
        if seconds < 50 {
            speedDurationForAnimation = 5.0
            durationForAnimationHatches = 3.3
            durationForSpeedMotionForRotateCars = 4.5
    
        } else if seconds > 50 && seconds < 100 {
            speedDurationForAnimation = 4.0
            durationForAnimationCars = 2.5
            durationForSpeedMotionForRotateCars = 4.0
            durationForAnimationHatches = 3.0
        } else if seconds > 100 {
            speedDurationForAnimation = 3.0
            durationForSpeedMotionForRotateCars = 3.0
            durationForAnimationHatches = 2.5
            durationForAnimationCars = 2.0
        }
        
    }
    
    func audioPlay(){
            guard let sound = Bundle.main.url(forResource: "GoSound", withExtension: "mp3") else {return}
            
            try? AVAudioSession.sharedInstance().setCategory(.playback)
            try? AVAudioSession.sharedInstance().setActive(true)
        playerCarSound = try? AVAudioPlayer(contentsOf: sound)
        playerCarSound?.play()
    }
    
    func playerCrashAudio(){
        guard let crashSound = Bundle.main.url(forResource: "crashSound1", withExtension: "mp3") else {return}
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        playerCarCrash = try? AVAudioPlayer(contentsOf: crashSound)
        playerCarCrash?.play()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+2) {
            self.playerCarCrash?.stop()
        }
    }
    
    func playerRotateSound(){
        guard let crasSound = Bundle.main.url(forResource: "wizg", withExtension: "mp3") else {return}
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        playerWizg = try? AVAudioPlayer(contentsOf: crasSound)
        playerWizg?.play()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+1) {
            self.playerWizg?.stop()
        }
    }
    
    func playerLongRotateSound(){
        guard let rotateSound = Bundle.main.url(forResource: "wizg1", withExtension: "mp3") else {return}
        try? AVAudioSession.sharedInstance().setCategory(.playback)
        try? AVAudioSession.sharedInstance().setActive(true)
        
        playerWizgLongRotate = try? AVAudioPlayer(contentsOf: rotateSound)
        playerWizgLongRotate?.play()
        
        DispatchQueue.main.asyncAfter(deadline: .now()+2) {
            self.playerWizgLongRotate?.stop()
        }
    }
}


