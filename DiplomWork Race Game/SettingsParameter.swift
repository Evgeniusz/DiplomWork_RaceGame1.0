//
//  SettingsParameter.swift
//  DiplomWork Race Game
//
//  Created by Apple on 11.12.25.
//

import UIKit


final class Parameter: Codable {
    var name: String
    var car: Int
    var border: Int
    var timer: Int
    var date : String
    
    init(name: String, car: Int, border: Int, timer: Int, date: String) {
        self.name = name
        self.car = car
        self.border = border
        self.timer = timer
        self.date = date
    }
    
}


//final class ArraySave: Codable {
//    var array: [Parameter]
//    
//    init(array: [Parameter]) {
//        self.array = array
//    }
//}

