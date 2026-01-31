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
    private var resultDefaultArray : [Parameter] = []
    var firstStart = 0
    var currentPlayResult = "zero"
    
    private lazy var tableView: UITableView = {
        let table = UITableView()
        table.register(ATableViewRecordsCell.self, forCellReuseIdentifier: ATableViewRecordsCell.identifier)
        table.dataSource = self
        table.delegate = self
        return table
    }()
    
//  ONE
    
    private let backgroundImage: UIImageView = {
        let image = UIImageView()
        image.contentMode = .scaleAspectFill
        return image
    }()
    
    private let buttonBack: UIButton = {
        let button = UIButton(type: .system)
        button.setTitle("< Records".localized, for: .normal)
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
        tryToLoadArraysResult()
        defaultRecordsBuild()
        loadData()
        addSubviews()
        makeAllObjectsPositions()
        actionButtonBack()
        motionInPage()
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
        alphaViewForTabl.addSubview(tableView) //add new
        alphaViewForTabl.isUserInteractionEnabled = true
// TWO
    }
    
    func makeAllObjectsPositions(){
        backgroundImage.snp.makeConstraints { make in
            make.edges.equalToSuperview()
        }
        
        buttonBack.snp.makeConstraints { make in
            make.left.equalToSuperview().offset(standartOfsset)
            make.top.equalToSuperview().offset(standartOfsset*3)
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
        
        tableView.snp.makeConstraints { make in  // add new
            make.edges.equalToSuperview()
        }
    }
    
    func motionInPage() {
        alphaViewForTabl.snp.makeConstraints { make in
            make.top.equalTo(buttonBack.snp.bottom).offset(standartOfsset)
            make.right.equalTo(containerForMotionUnvisible.snp.left)
            make.bottom.equalTo(containerForMotionUnvisible).inset(standartOfsset)
            make.width.equalTo(containerForMotionUnvisible.snp.width)
        }
        //THREE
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
        //FOUR
        UIView.animate(withDuration: 1) {
            self.view.layoutIfNeeded()
        }
    }
    // MARK: Work with array
    func defaultRecordsBuild(){
        if resultDefaultArray.isEmpty == true {
            let player1 = Parameter(name: "Harry".localized, car: 1, border: 1, timer: 18, date: "Mar 15/25 14:30")
            let player2 = Parameter(name: "Alessa".localized, car: 3, border: 1, timer: 32, date: "Jul 3/25 09:15")
            let player3 = Parameter(name: "Kris".localized, car: 1, border: 2, timer: 16, date: "Nov 22/24 18:45")
            let player4 = Parameter(name: "Jill".localized, car: 2, border: 1, timer: 90, date: "Jan 7/25 23:10")
            let player5 = Parameter(name: "Ada".localized, car: 3, border: 1, timer: 18, date: "Sep 30/25 06:20")
            let player6 = Parameter(name: "Klar".localized, car: 1, border: 1, timer: 34, date: "May 18/23 12:00")
            let player7 = Parameter(name: "Leon".localized, car: 1, border: 3, timer: 56, date: "Aug 11/25 16:55")
            let player8 = Parameter(name: "Deacon".localized, car: 2, border: 3, timer: 47, date: "Dec 25/24 00:01")
            let player9 = Parameter(name: "Boozer".localized, car: 1, border: 1, timer: 89, date: "Apr 1/25 08:30")
            let player10 = Parameter(name: "Geralt".localized, car: 3, border: 2, timer: 100, date: "Oct 31/24 20:00")
            resultDefaultArray = [player1, player2, player3, player4, player5, player6, player7, player8, player9, player10]
        } else {
            return
        }
    }
    // MARK: Stack of results building
    func stackBuilding(){
        resultDefaultArray = resultDefaultArray.sorted(by: {$0.timer>$1.timer})
//        FIVE
    }

    func tryToSveArrayResult(){
        saver.saveArrayTry(resultDefaultArray)
            }
    
    func tryToLoadArraysResult(){
        guard let data = saver.loadArrayTry() else {return}
        resultDefaultArray = data
    }
}

extension ViewController4Records: UITableViewDataSource, UITableViewDelegate {
    
    func tableView(_ tableView: UITableView, numberOfRowsInSection section: Int) -> Int {
        resultDefaultArray.count
    }
    
    func tableView(_ tableView: UITableView, cellForRowAt indexPath: IndexPath) -> UITableViewCell {
        guard let cell = tableView.dequeueReusableCell(withIdentifier: ATableViewRecordsCell.identifier, for: indexPath) as? ATableViewRecordsCell else {return UITableViewCell()}
        
        cell.configure(with: resultDefaultArray[indexPath.row])
        return cell
    }
    
    func tableView(_ tableView: UITableView, didSelectRowAt indexPath: IndexPath){
        tableView.deselectRow(at: indexPath, animated: true)
    }
    
    func tableView(_ tableView: UITableView, titleForHeaderInSection section: Int) -> String?{
        if section == 0 {
            return "Name            Difficult            Score             Date".localized
        } else {
            return "No one results in table".localized
        }
    }
    
}
