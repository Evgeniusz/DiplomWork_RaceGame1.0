//
//  ATableViewRecordsCell.swift
//  DiplomWork Race Game
//
//  Created by Apple on 9.01.26.
//

import UIKit
import SnapKit

final class ATableViewRecordsCell: UITableViewCell {
    static var identifier : String {"\(Self.self)"}
    
    private let labelName: UILabel = {
        let label = UILabel()
        label.textAlignment = .left
        label.textColor = .black
        label.numberOfLines = 0
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()
    
    private let labelCar: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.font = .systemFont(ofSize: 15)
        return label
    }()
    
    private let labelOptions: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()
    
    private let labelDate: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.font = .systemFont(ofSize: 15)
        label.numberOfLines = 0
        return label
    }()
    
    private let labelTimer: UILabel = {
        let label = UILabel()
        label.textAlignment = .center
        label.textColor = .black
        label.font = .systemFont(ofSize: 15, weight: .bold)
        return label
    }()
    
    override init(style: UITableViewCell.CellStyle, reuseIdentifier: String?) {
        super .init(style: style, reuseIdentifier: reuseIdentifier)
        configureCell()
    }
    
    required init?(coder: NSCoder) {
        fatalError("init(coder:) has not been implemented")
    }
    
    func configureCell() {
        contentView.addSubview(labelName)
        contentView.addSubview(labelCar)
        contentView.addSubview(labelOptions)
        contentView.addSubview(labelTimer)
        contentView.addSubview(labelDate)
        
        labelName.snp.makeConstraints { make in
            make.top.equalToSuperview().offset(5)
            make.left.equalToSuperview().offset(10)
            make.width.equalToSuperview().dividedBy(5)
        }
        labelCar.snp.makeConstraints { make in
            make.left.equalTo(labelName)
            make.bottom.equalToSuperview().inset(5)
            make.top.equalTo(labelName.snp.bottom).offset(10)
        }
        labelOptions.snp.makeConstraints { make in
            make.left.equalTo(labelName.snp.right).offset(10)
            make.top.bottom.equalToSuperview()
            make.width.equalToSuperview().dividedBy(4)
        }
        labelTimer.snp.makeConstraints { make in
            make.left.equalTo(labelOptions.snp.right).offset(10)
            make.top.bottom.equalToSuperview()
            make.width.equalTo(labelName.snp.width)
        }
        labelDate.snp.makeConstraints { make in
            make.left.equalTo(labelTimer.snp.right).offset(10)
            make.right.equalToSuperview().inset(5)
            make.top.bottom.equalToSuperview()
        }
    }
    
    func carName(for car: Int) -> String {
        var name = ""
        switch car{
        case 1: name = "Ferarri".localized
        case 2: name = "Bmw M1".localized
        case 3: name = "EVO X".localized
        default: break
        }
        return name
    }
    
    func borderName(for border: Int) -> String {
        var name = ""
        switch border{
        case 1: name = "Easy".localized
        case 2: name = "Medium".localized
        case 3: name = "Hard".localized
        default: break
        }
        return name
    }
    
    func configure(with text: Parameter){
        labelName.text = text.name
        labelCar.text = carName(for: text.car)
        labelOptions.text = borderName(for: text.border)
        labelDate.text = text.date
        labelTimer.text = "\(text.timer)"
    }
    
    override func prepareForReuse() {
        super.prepareForReuse()
        labelName.text = nil
        labelCar.text = nil
        labelTimer.text = nil
        labelOptions.text = nil
        labelDate.text = nil
    }
}

