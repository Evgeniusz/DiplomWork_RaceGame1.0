//
//  ViewController3Settings.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//
import UIKit
import SnapKit
import Foundation

class ViewController3Settings: UIViewController{
    var standartHeightToLabelsButtons: CGFloat = 50
    var standartOffsetBetweenObjexts: CFloat = 30
    let standartOffsetLeftRight: CGFloat = 16
    var standartHeightToObjects: CGFloat = 150
    
    private let imageBackground: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        return image
    }()
    
    private let containerCircle: UIView = {
        let object = UIView()
        object.roundCorners(radius: 75)
        return object
    }()
    
    private let playerImageCircle: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        image.roundCorners(radius: 75)
        image.layer.borderWidth = 2
        image.layer.borderColor = .init(red: 255, green: 255, blue: 255, alpha: 1)
        image.alpha = 0.7
        image.clipsToBounds = true
        return image
    }()
    
    private let addImageButton: UIButton = {
        let button = UIButton()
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
        frame.backgroundColor = .white.withAlphaComponent(0.7)
        return frame
    }()
    
    private let frameToBarriers: UIView = {
        let frame = UIView()
        frame.backgroundColor = .white.withAlphaComponent(0.7)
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
        image.backgroundColor = .red
        return image
    }()
    
    private let viewBorder: UIImageView = {
        let image = UIImageView()
        image.backgroundColor = .blue
        return image
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        start()
        buttonSettingsAction()
    }
    
    override func viewDidLayoutSubviews() {
        super.viewDidLayoutSubviews()
        containerCircle.dropShadow(radius: 15)
    }
    
    //MARK: Actions to buttons
    
    func buttonSettingsAction(){
        let action = UIAction {_ in
            self.buttonSettingsFuncCode()
        }
        buttonSettingsBack.addAction(action, for: .touchUpInside)
    }
    
    func buttonSettingsFuncCode(){
        navigationController?.popViewController(animated: true)
    }
    
    
    func start() {
        self.addAllSubviews()
        self.addAllConstraints()
        
    }
    
    //MARK: Subviews adding
    func addAllSubviews(){
        view.addSubview(imageBackground)
        view.addSubview(buttonSettingsBack)
        view.addSubview(containerCircle)
        view.addSubview(playerImageCircle)
        view.addSubview(addImageButton)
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
    }
    
    //MARK: Constraints adding
    func addAllConstraints(){
        imageBackground.image = UIImage(named: "settings")
        imageBackground.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        buttonSettingsBack.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(standartHeightToLabelsButtons)
            make.left.equalToSuperview().offset(standartOffsetLeftRight)
            make.height.equalTo(standartHeightToLabelsButtons)
        }
        playerImageCircle.image = UIImage(named: "playerDefault")
        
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
    }
}
