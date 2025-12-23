//
//  ViewController4Records.swift
//  DiplomWork Race Game
//
//  Created by Apple on 13.11.25.
//
import UIKit
import SnapKit

class ViewController4Records: UIViewController {
    let saver = SaveLoadManager()
    var savedInformation = Parameter(name: "", car: 0, border: 0, timer: 0, date: "")
    let standartOfsset: CGFloat = 16
    var resultDefaultArray : [Parameter] = []
    var firstStart = 0
    var currentPlayResult = "zero"
    
    private let verticalStack: UIStackView = {
        let stack = UIStackView()
        stack.axis = .vertical
        stack.distribution = .equalSpacing
        stack.alignment = .fill
        stack.spacing = 0
        return stack
    }()
    
    private let backgroundImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        return image
    }()
    
    private let buttonBack: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("< Records", for: .normal)
        button.setTitleColor(.black, for: .normal)
        button.titleLabel?.font = .systemFont(ofSize: 40, weight: .light)
        button.titleLabel?.textAlignment = .left
        return button
    }()
    
    private let containerForMotionUnvisible: UIView = {
        let container = UIView()
        return container
    }()
    
    private let alphaViewForTabl: UIImageView = {
        let view = UIImageView()
        view.backgroundColor = .white
        view.alpha = 0.5
        return view
    }()
    
    override func viewDidLoad() {
        super.viewDidLoad()
        start()
    }
    
    private func actionButtonBack(){
        let action = UIAction {_ in
            self.tryToSveArrayResult()
            self.navigationController?.popViewController(animated: true)
        }
        buttonBack.addAction(action, for: .touchUpInside)
    }
    
    func start(){
        addSubviews()
        makeAllObjectsPositions()
        actionButtonBack()
        motionInPage()
        tryToLoadArraysResult()
        defaultRecordsBuild()
        loadData()
        stackBuilding()
    }
    
    func loadData(){
        guard let text = saver.loadSwitch(for: Keys.currentPlayResultSwitch) else {return}
        currentPlayResult = text
        
        guard let data = saver.loadDefaults() else {return}
        savedInformation = Parameter(name: data.name, car: data.car, border: data.border, timer: data.timer, date: data.date)
        
        if savedInformation.timer > 0 && currentPlayResult == "zero" {
            resultDefaultArray.append(savedInformation)
            currentPlayResult = "one"
            saver.saveSwitch(for: currentPlayResult)
        } else {
            return
        }
    }
    
    func addSubviews(){
        view.addSubview(backgroundImage)
        backgroundImage.image = UIImage(named: "records")
        view.addSubview(containerForMotionUnvisible)
        view.addSubview(alphaViewForTabl)
        view.addSubview(buttonBack)
        view.addSubview(verticalStack)
    }
    
    func makeAllObjectsPositions(){
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        buttonBack.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartOfsset)
            make.top.equalToSuperview().offset(50)
        }
        
        containerForMotionUnvisible.snp.makeConstraints { make in
            make.top.left.right.bottom.equalToSuperview()
        }
        
        alphaViewForTabl.snp.makeConstraints { make in
            make.top.equalTo(buttonBack.snp.bottom).offset(standartOfsset)
            make.left.equalTo(containerForMotionUnvisible.snp.right)
            make.bottom.equalTo(containerForMotionUnvisible).inset(standartOfsset)
            make.width.equalTo(containerForMotionUnvisible.snp.width)
        }
        
    }
    
    func motionInPage() {
        alphaViewForTabl.snp.makeConstraints { make in
            make.top.equalTo(buttonBack.snp.bottom).offset(standartOfsset)
            make.right.equalTo(containerForMotionUnvisible.snp.left)
            make.bottom.equalTo(containerForMotionUnvisible).inset(standartOfsset)
            make.width.equalTo(containerForMotionUnvisible.snp.width)
        }
        
        verticalStack.snp.makeConstraints { make in
            make.top.equalTo(alphaViewForTabl).offset(standartOfsset)
            make.left.equalTo(alphaViewForTabl.snp.right).offset(400)
        }
            
            UIView.animate(withDuration: 0.3) {
                
            } completion: { _ in
                self.motionView()
            }
        
    }
    
    func motionView(){
        alphaViewForTabl.snp.remakeConstraints { make in
            make.top.equalTo(buttonBack.snp.bottom).offset(standartOfsset)
            make.left.equalTo(containerForMotionUnvisible.snp.left).offset(standartOfsset)
            make.right.equalTo(containerForMotionUnvisible.snp.right).inset(standartOfsset)
            make.bottom.equalTo(containerForMotionUnvisible.snp.bottom).inset(standartOfsset)
        }
        
        verticalStack.snp.remakeConstraints { make in
            make.top.left.equalTo(alphaViewForTabl).offset(standartOfsset)
            make.right.equalTo(alphaViewForTabl).inset(standartOfsset)
        }
        
        UIView.animate(withDuration: 1) {
            self.view.layoutIfNeeded()
        }
    }
    // MARK: Work with array
    func defaultRecordsBuild(){
        if resultDefaultArray.isEmpty == true {
            let player1 = Parameter(name: "Harry", car: 1, border: 1, timer: 18, date: "Mar 15/25 14:30")
            let player2 = Parameter(name: "Alessa", car: 3, border: 1, timer: 32, date: "Jul 3/25 09:15")
            let player3 = Parameter(name: "Kris", car: 1, border: 2, timer: 16, date: "Nov 22/24 18:45")
            let player4 = Parameter(name: "Jill", car: 2, border: 1, timer: 90, date: "Jan 7/25 23:10")
            let player5 = Parameter(name: "Ada", car: 3, border: 1, timer: 18, date: "Sep 30/25 06:20")
            let player6 = Parameter(name: "Klar", car: 1, border: 1, timer: 34, date: "May 18/23 12:00")
            let player7 = Parameter(name: "Leon", car: 1, border: 3, timer: 56, date: "Aug 11/25 16:55")
            let player8 = Parameter(name: "Deacon", car: 2, border: 3, timer: 47, date: "Dec 25/24 00:01")
            let player9 = Parameter(name: "Boozer", car: 1, border: 1, timer: 89, date: "Apr 1/25 08:30")
            let player10 = Parameter(name: "Geralt", car: 3, border: 2, timer: 100, date: "Oct 31/24 20:00")
            resultDefaultArray = [player1, player2, player3, player4, player5, player6, player7, player8, player9, player10]
        } else {
            return
        }
    }
    // MARK: Stack of results building
    func stackBuilding(){
        resultDefaultArray = resultDefaultArray.sorted(by: {$0.timer>$1.timer})
        for (_, lines) in resultDefaultArray.enumerated(){
            let rowStack = UIStackView()
            rowStack.axis = .horizontal
            rowStack.spacing = 0
            rowStack.distribution = .fillEqually
            rowStack.layer.borderWidth = 1
            rowStack.layer.borderColor = UIColor.clear.cgColor
            let carName = carName(for: lines.car)
            let borderName = borderName(for: lines.border)
            let cell = [lines.name, carName, borderName, String(lines.timer), lines.date]
            for (_, data) in cell.enumerated() {
                let rows = UIStackView()
                rows.axis = .vertical
                rowStack.addArrangedSubview(rows)
                rows.layer.borderWidth = 1
                rows.layer.borderColor = UIColor.clear.cgColor
                let label = UILabel()
                label.text = data
                label.textAlignment = .center
                label.numberOfLines = 0
                label.font = .systemFont(ofSize: 15)
                rows.addArrangedSubview(label)
                label.snp.makeConstraints { make in
                    make.edges.equalToSuperview()
                }
            }
            verticalStack.addArrangedSubview(rowStack)
        }
    }
    
    private func carName(for car: Int) -> String {
        var name = ""
        switch car{
        case 1: name = "Ferarri"
        case 2: name = "Bmw M1"
        case 3: name = "EVO X"
        default: break
        }
        return name
    }
    
    private func borderName(for border: Int) -> String {
        var name = ""
        switch border{
        case 1: name = "Easy"
        case 2: name = "Medium"
        case 3: name = "Hard"
        default: break
        }
        return name
    }
    
    func tryToSveArrayResult(){
        saver.saveArrayTry(resultDefaultArray)
            }
    
    func tryToLoadArraysResult(){
        guard let data = saver.loadArrayTry() else {return}
        resultDefaultArray = data
        print(resultDefaultArray.count)
        print("done")
    }
}
