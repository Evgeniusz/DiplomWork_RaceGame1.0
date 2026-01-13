//
//  ViewController3Settings.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//
import UIKit
import SnapKit
import Foundation

class ViewController3Settings: UIViewController {
    
    let saver = SaveLoadManager()
    var recognizre = UITapGestureRecognizer()
    var standartHeightToLabelsButtons: CGFloat = 50
    var standartOffsetBetweenObjexts: CFloat = 30
    let standartOffsetLeftRight: CGFloat = 16
    var standartHeightToObjects: CGFloat = 150
    var radius: CGFloat = 75
    var counterCars = 1
    var counterBarriers = 1
    var name = String()
    var gameSettings = Parameter(name: "Player", car: 1, border: 1, timer: 0, date: "")
    var seconds: Int = 0
    var userImageName = ""
    var date: String = ""
    let screenHeight = UIScreen.main.bounds.height
    let screeenWeight = UIScreen.main.bounds.width
    let stammWeight:CGFloat = 402
    let stammHeight:CGFloat = 874
    
    private let imageBackground: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        return image
    }()
    
    private let containerCircle: UIView = {
        let object = UIView()
//        object.roundCorners(radius: radius)
        return object
    }()
    
    private let playerImageCircle: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
//        image.roundCorners(radius: 75)
        image.layer.borderWidth = 2
        image.layer.borderColor = .init(red: 255, green: 255, blue: 255, alpha: 1)
        image.alpha = 0.7
        image.clipsToBounds = true
        return image
    }()
    
    private let addImageButton: UIButton = {
        let button = UIButton()
        button.alpha = 1
        button.setTitle("addImage", for: .normal)
        button.setImage(UIImage(named: "addImage"), for: .normal)
        return button
    }()
    
    private let buttonSettingsBack: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("< Settings", for: .normal)
        button.setTitleColor(.white, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .light)
        button.titleLabel?.textAlignment = .left
        return button
    }()
    
    private let textField: UITextField = {
        let textField = UITextField()
        textField.backgroundColor = .white.withAlphaComponent(0.7)
        textField.placeholder = "Player"
        textField.textAlignment = .center
        return textField
    }()
    
    private let labelToChooseCar: UILabel = {
        let label = UILabel()
        label.text = "Choose car"
        label.textAlignment = .left
        label.textColor = .white
        label.font = .systemFont(ofSize: 20)
        return label
    }()
    
    private let labelToChooseBarrier: UILabel = {
        let label = UILabel()
        label.text = "Choose barrier"
        label.textAlignment = .left
        label.textColor = .white
        label.font = .systemFont(ofSize: 20)
        return label
    }()
    
    private let frameToCars: UIView = {
        let frame = UIView()
        frame.clipsToBounds = true
        return frame
    }()
    
    private let frameToBarriers: UIView = {
        let frame = UIView()
        frame.clipsToBounds = true
        return frame
    }()
    
    private let buttonLeftCar: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(named: "left"), for: .normal)
        return button
    }()
    
    private let buttonRightCar: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(named: "right"), for: .normal)
        return button
    }()
    
    private let buttonLeftBarrier: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(named: "left"), for: .normal)
        return button
    }()
    
    private let buttonRightBarrier: UIButton = {
        let button = UIButton()
        button.setImage(UIImage(named: "right"), for: .normal)
        return button
    }()
    
    private let viewCar: UIImageView = {
        let image = UIImageView()
        image.clipsToBounds = true
        return image
    }()
    
    private let chooseImageCar: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let viewBorder: UIImageView = {
        let image = UIImageView()
        image.clipsToBounds = true
        return image
    }()
    
    private let chooseImageBorder: UIImageView = {
        let image = UIImageView()
        return image
    }()
    
    private let viewToNameCarsUnderPhoto: UIImageView = {
        let view = UIImageView()
        view.alpha = 0.5
        return view
    }()
    
    private let viewToNabeBarriersUnderFoto: UIImageView = {
        let image = UIImageView()
        image.alpha = 0.5
        return image
    }()
    
    
    override func viewDidLoad() {
        super.viewDidLoad()
        cinfigureDimensionsScreen(height: screenHeight, width: screeenWeight)
        start()
        buttonSettingsAction()
        buttonLeftActionCars()
        buttonRightActionCars()
        buttonLeftActionBarriers()
        buttonRightActionBarriers()
        loadUserImage()
        loadInformation()
        switcher()
        motionPictureCar()
        motionPictureBarrier()
        addPhotoImageButton()
        configureRecognizer()
        textField.delegate = self
    }
    
    func configureRecognizer() {
        recognizre = UITapGestureRecognizer(target: self, action: #selector(recognize))
        view.addGestureRecognizer(recognizre)
    }
    
    @objc func recognize(){
        textField.endEditing(true)
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerCircle.dropShadow(radius: 15)
    }
    
    func cinfigureDimensionsScreen (height: CGFloat, width: CGFloat) {
        if height < stammHeight, width < stammWeight {
            standartHeightToLabelsButtons = 40
            standartOffsetBetweenObjexts = 20
            standartHeightToObjects = 120
            containerCircle.roundCorners(radius: standartHeightToObjects/2)
            playerImageCircle.roundCorners(radius: standartHeightToObjects/2)
        } else {
            containerCircle.roundCorners(radius: standartHeightToObjects)
            playerImageCircle.roundCorners(radius: standartHeightToObjects)
        }
    }
    
    //MARK: Actions to buttons
    
    func addPhotoImageButton(){
        let action = UIAction{_ in
            self.showImagePickerAlert()
            print("done")
        }
        addImageButton.addAction(action, for: .touchUpInside)
    }
    
    func buttonSettingsAction(){
        let action = UIAction {_ in
            self.buttonSettingsFuncCode()
        }
        buttonSettingsBack.addAction(action, for: .touchUpInside)
    }
    
    func buttonSettingsFuncCode(){
        self.saveInformation(gameSettings)
        navigationController?.popViewController(animated: true)
    }
    
    func buttonLeftActionCars(){
        let action = UIAction(){_ in
            self.counterCars-=1
            self.switcher()
            print(self.counterCars)
        }
        buttonLeftCar.addAction(action, for: .touchUpInside)
    }
    
    func buttonRightActionCars(){
        let action = UIAction(){_ in
            self.counterCars+=1
            self.switcher()
            print(self.counterCars)
        }
        buttonRightCar.addAction(action, for: .touchUpInside)
    }
    
    func buttonLeftActionBarriers(){
        let action = UIAction{_ in
            self.counterBarriers -= 1
            self.switcher()
            print(self.counterBarriers)
        }
        buttonLeftBarrier.addAction(action, for: .touchUpInside)
    }
    
    func buttonRightActionBarriers(){
        let action = UIAction{_ in
            self.counterBarriers += 1
            self.switcher()
            print(self.counterBarriers)
        }
        buttonRightBarrier.addAction(action, for: .touchUpInside)
    }
    
    
    func start() {
        self.addAllSubviews()
        self.addAllConstraints()
        self.addImages()
        buttonLeftCar.isEnabled = false
        buttonLeftBarrier.isEnabled = false
    }
    
    //MARK: Subviews adding
    func addAllSubviews(){
        view.addSubview(imageBackground)
        view.addSubview(buttonSettingsBack)
        view.addSubview(containerCircle)
        view.addSubview(playerImageCircle)
        playerImageCircle.addSubview(addImageButton)
        playerImageCircle.isUserInteractionEnabled = true
        view.addSubview(textField)
        view.addSubview(labelToChooseCar)
        view.addSubview(frameToCars)
        view.addSubview(labelToChooseBarrier)
        view.addSubview(frameToBarriers)
        view.addSubview(buttonLeftCar)
        view.addSubview(buttonRightCar)
        view.addSubview(buttonLeftBarrier)
        view.addSubview(buttonRightBarrier)
        view.addSubview(viewCar)
        view.addSubview(viewBorder)
        frameToCars.addSubview(viewToNameCarsUnderPhoto)
        viewCar.addSubview(chooseImageCar)
        frameToBarriers.addSubview(viewToNabeBarriersUnderFoto)
        viewBorder.addSubview(chooseImageBorder)
        
    }
    
    func loadUserImage(){
        guard let name = saver.loadPhotoName(for: Keys.photoName) else {return}
        guard let image = saver.loadImage(name: name) else {return}
        addImageButton.setImage(image, for: .normal)
        configureUserAvatar()
    }
    
    //MARK: Constraints adding
    func addAllConstraints(){
        
        imageBackground.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        buttonSettingsBack.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(standartHeightToLabelsButtons)
            make.left.equalToSuperview().offset(standartOffsetLeftRight)
            make.height.equalTo(standartHeightToLabelsButtons)
        }
        
        playerImageCircle.snp.makeConstraints { make in
            make.left.equalTo(buttonSettingsBack)
            make.top.equalTo(buttonSettingsBack.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartHeightToObjects)
            make.width.equalTo(playerImageCircle.snp.height)
        }
        
        containerCircle.snp.makeConstraints { make in
            make.edges.equalTo(playerImageCircle)
        }
        
        addImageButton.snp.makeConstraints { make in
            make.center.equalTo(playerImageCircle)
            make.width.height.equalTo(standartHeightToLabelsButtons)
        }
        
        textField.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartOffsetLeftRight)
            make.right.equalToSuperview().inset(standartOffsetLeftRight)
            make.top.equalTo(playerImageCircle.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartOffsetBetweenObjexts)
        }
        
        labelToChooseCar.snp.makeConstraints { make in
            make.left.right.equalTo(textField)
            make.top.equalTo(textField.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartOffsetBetweenObjexts)
        }
        
        frameToCars.snp.makeConstraints { make in
            make.left.right.equalTo(textField)
            make.top.equalTo(labelToChooseCar.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartHeightToObjects)
        }
        
        labelToChooseBarrier.snp.makeConstraints { make in
            make.left.right.equalTo(textField)
            make.top.equalTo(frameToCars.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartOffsetBetweenObjexts)
        }
        
        frameToBarriers.snp.makeConstraints { make in
            make.left.right.equalTo(textField)
            make.top.equalTo(labelToChooseBarrier.snp.bottom).offset(standartOffsetBetweenObjexts)
            make.height.equalTo(standartHeightToObjects)
        }
        
        buttonLeftCar.snp.makeConstraints { make in
            make.left.equalTo(frameToCars).offset(standartOffsetLeftRight)
            make.centerY.equalTo(frameToCars.snp.centerY)
            make.height.equalTo(standartHeightToLabelsButtons)
            make.width.equalTo(standartOffsetLeftRight)
        }
        
        buttonRightCar.snp.makeConstraints { make in
            make.right.equalTo(frameToCars.snp.right).inset(standartOffsetLeftRight)
            make.width.height.equalTo(buttonLeftCar)
            make.top.equalTo(buttonLeftCar)
        }
        
        buttonLeftBarrier.snp.makeConstraints { make in
            make.left.equalTo(frameToBarriers).offset(standartOffsetLeftRight)
            make.centerY.equalTo(frameToBarriers.snp.centerY)
            make.height.equalTo(standartHeightToLabelsButtons)
            make.width.equalTo(standartOffsetLeftRight)
        }
        
        buttonRightBarrier.snp.makeConstraints { make in
            make.right.equalTo(frameToBarriers.snp.right).inset(standartOffsetLeftRight)
            make.width.height.equalTo(buttonLeftCar)
            make.top.equalTo(buttonLeftBarrier)
        }
        
        viewCar.snp.makeConstraints { make in
            make.center.equalTo(frameToCars.snp.center)
            make.top.equalTo(frameToCars).offset(standartOffsetLeftRight)
            make.bottom.equalTo(frameToCars).inset(standartOffsetLeftRight)
            make.width.equalTo(viewCar.snp.height)
        }
        
        viewBorder.snp.makeConstraints { make in
            make.center.equalTo(frameToBarriers.snp.center)
            make.top.equalTo(frameToBarriers).offset(standartOffsetLeftRight)
            make.bottom.equalTo(frameToBarriers).inset(standartOffsetLeftRight)
            make.width.equalTo(viewBorder.snp.height)
        }
        
        chooseImageCar.snp.makeConstraints { make in
            make.left.equalTo(viewCar.snp.left)
            make.height.equalTo(viewCar)
            make.width.equalTo(viewCar.snp.height).multipliedBy(3)
        }
        
        viewToNameCarsUnderPhoto.snp.makeConstraints { make in
            make.height.equalTo(frameToCars.snp.width).multipliedBy(1)
            make.width.equalTo(viewToNameCarsUnderPhoto.snp.height).multipliedBy(3)
            make.left.equalTo(frameToCars.snp.left)
            make.centerY.equalTo(frameToCars.snp.centerY)
        }
        
        chooseImageBorder.snp.makeConstraints { make in
            make.left.equalTo(viewBorder.snp.left)
            make.height.equalTo(viewBorder)
            make.width.equalTo(viewBorder.snp.height).multipliedBy(3)
        }
        
        viewToNabeBarriersUnderFoto.snp.makeConstraints { make in
            make.height.equalTo(frameToBarriers.snp.width).multipliedBy(1)
            make.width.equalTo(viewToNabeBarriersUnderFoto.snp.height).multipliedBy(3)
            make.left.equalTo(frameToBarriers.snp.left)
            make.centerY.equalTo(frameToBarriers.snp.centerY)
        }
        
    }
    
    //MARK: Add Images
    func addImages(){
        imageBackground.image = UIImage(named: "settings")
        playerImageCircle.image = UIImage(named: "playerDefault")
        chooseImageCar.image = UIImage(named: "carBack")
        viewToNameCarsUnderPhoto.image = UIImage(named: "choose")
        viewToNabeBarriersUnderFoto.image = UIImage(named: "barriersBack1")
        chooseImageBorder.image = UIImage(named: "barriersBack")
    }
    //MARK: Cars and barriers choose func
    
    func switcher(){
        switch counterCars{
        case 1: buttonLeftCar.isEnabled = false
                self.motionPictureCar()
        case 2: buttonRightCar.isEnabled = true
                buttonLeftCar.isEnabled = true
                self.motionPictureCar()
        case 3: buttonRightCar.isEnabled = false
                buttonLeftCar.isEnabled = true
                self.motionPictureCar()
        default: break
        }
        
        switch counterBarriers {
        case 1: buttonLeftBarrier.isEnabled = false
                self.motionPictureBarrier()
        case 2: buttonRightBarrier.isEnabled = true
                buttonLeftBarrier.isEnabled = true
                self.motionPictureBarrier()
        case 3: buttonRightBarrier.isEnabled = false
                buttonLeftBarrier.isEnabled = true
                self.motionPictureBarrier()
        default: break
        }
    }
    
    func motionPictureCar(){
        if counterCars == 1 {
            chooseImageCar.snp.remakeConstraints { make in
                make.left.equalTo(viewCar.snp.left)
                make.height.equalTo(viewCar)
                make.width.equalTo(viewCar.snp.height).multipliedBy(3)
            }
            
            viewToNameCarsUnderPhoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToCars.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNameCarsUnderPhoto.snp.height).multipliedBy(3)
                make.left.equalTo(frameToCars.snp.left)
                make.centerY.equalTo(frameToCars.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
        } else if counterCars == 2{
            chooseImageCar.snp.remakeConstraints { make in
                make.center.equalTo(viewCar.snp.center)
                make.height.equalTo(viewCar)
                make.width.equalTo(viewCar.snp.height).multipliedBy(3)
            }
            
            viewToNameCarsUnderPhoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToCars.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNameCarsUnderPhoto.snp.height).multipliedBy(3)
                make.centerX.equalTo(frameToCars.snp.centerX)
                make.centerY.equalTo(frameToCars.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
            
        } else if counterCars == 3{
            chooseImageCar.snp.remakeConstraints { make in
                make.right.equalTo(viewCar.snp.right)
                make.height.equalTo(viewCar)
                make.width.equalTo(viewCar.snp.height).multipliedBy(3)
            }
            
            viewToNameCarsUnderPhoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToCars.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNameCarsUnderPhoto.snp.height).multipliedBy(3)
                make.right.equalTo(frameToCars.snp.right)
                make.centerY.equalTo(frameToCars.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
        }
    }
    
    func motionPictureBarrier(){
        if counterBarriers == 1 {
            chooseImageBorder.snp.remakeConstraints { make in
                make.left.equalTo(viewBorder.snp.left)
                make.height.equalTo(viewBorder)
                make.width.equalTo(viewBorder.snp.height).multipliedBy(3)
            }
            
            viewToNabeBarriersUnderFoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToBarriers.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNabeBarriersUnderFoto.snp.height).multipliedBy(3)
                make.left.equalTo(frameToBarriers.snp.left)
                make.centerY.equalTo(frameToBarriers.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
        } else if counterBarriers == 2{
            chooseImageBorder.snp.remakeConstraints { make in
                make.center.equalTo(viewBorder.snp.center)
                make.height.equalTo(viewBorder)
                make.width.equalTo(viewBorder.snp.height).multipliedBy(3)
            }
            
            viewToNabeBarriersUnderFoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToBarriers.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNabeBarriersUnderFoto.snp.height).multipliedBy(3)
                make.centerX.equalTo(frameToBarriers.snp.centerX)
                make.centerY.equalTo(frameToBarriers.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
            
        } else if counterBarriers == 3{
            chooseImageBorder.snp.remakeConstraints { make in
                make.right.equalTo(viewBorder.snp.right)
                make.height.equalTo(viewBorder)
                make.width.equalTo(viewBorder.snp.height).multipliedBy(3)
            }
            
            viewToNabeBarriersUnderFoto.snp.remakeConstraints { make in
                make.height.equalTo(frameToBarriers.snp.width).multipliedBy(1)
                make.width.equalTo(viewToNabeBarriersUnderFoto.snp.height).multipliedBy(3)
                make.right.equalTo(frameToBarriers.snp.right)
                make.centerY.equalTo(frameToBarriers.snp.centerY)
            }
            
            UIView.animate(withDuration: 0.3) {
                self.view.layoutIfNeeded()
            }
        }
    }
    // MARK: Saver
    func saveInformation(_ parameter: Parameter){
        if let text = textField.text {
//            if text.count == 0 {     // new line to test default name
//                gameSettings = Parameter(name: "Player", car: counterCars, border: counterBarriers, timer: seconds, date: date)
//                saver.saveDefaults(gameSettings)
//            } else {
                gameSettings = Parameter(name: text, car: counterCars, border: counterBarriers, timer: seconds, date: date)
                saver.saveDefaults(gameSettings)
                print(gameSettings.car, gameSettings.border)
//            }
        }
    }
    
    func loadInformation(){
        guard let parametrsLoad = saver.loadDefaults() else {
            return
        }
        textField.text = parametrsLoad.name
        gameSettings = Parameter(name: parametrsLoad.name, car: parametrsLoad.car, border: parametrsLoad.border, timer: parametrsLoad.timer, date: parametrsLoad.date)
        counterCars = gameSettings.car
        counterBarriers = gameSettings.border
    }
    
    private func imagePicker(_ source: UIImagePickerController.SourceType) {
        let imagePicker = UIImagePickerController()
        imagePicker.delegate = self
        imagePicker.sourceType = source
        present(imagePicker, animated: true)
    }
    
    private func showImagePickerAlert(){
        let alert = UIAlertController(title: "Choose Photo", message: nil, preferredStyle: .actionSheet)
        
        let camera = UIAlertAction(title: "Camera", style: .default) { [weak self] _ in
            self?.imagePicker(.camera)
        }
        let memory = UIAlertAction(title: "Memory Library", style: .default) {[weak self] _ in
            self?.imagePicker(.photoLibrary)
        }
        let back = UIAlertAction(title: "Back", style: .cancel)
        
        alert.addAction(camera)
        alert.addAction(memory)
        alert.addAction(back)
        
        present(alert, animated: true)
    }
    
    func configureUserAvatar(){
        playerImageCircle.alpha = 1
        addImageButton.snp.remakeConstraints { make in
            make.width.height.equalToSuperview()
            make.center.equalToSuperview()
        }
    }
    
    
   
}

extension ViewController3Settings: UIImagePickerControllerDelegate, UINavigationControllerDelegate {
    public func imagePickerController(_ picker: UIImagePickerController, didFinishPickingMediaWithInfo info: [UIImagePickerController.InfoKey : Any]) {
        guard let image = info[UIImagePickerController.InfoKey.originalImage] as? UIImage else { return }
        self.addImageButton.setImage(image, for: .normal)
        self.configureUserAvatar()
        guard let someImage = saver.saveImage(image: image) else {return}
        userImageName = someImage
        saver.savePhotoName(userImageName)
        
        picker.dismiss(animated: true)
    }
    
    public func imagePickerControllerDidCancel(_ picker: UIImagePickerController) {
        picker.dismiss(animated: true)
    }
}

extension ViewController3Settings: UITextFieldDelegate {
    func textFieldShouldBeginEditing(_ textField: UITextField) -> Bool {
        return true
    }
    
    func textFieldShouldEndEditing(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        return true
    }
    
    func textFieldShouldReturn(_ textField: UITextField) -> Bool {
        textField.endEditing(true)
        guard let enteredText = textField.text else {
            return true
        }
        
        return true
    }
}
