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
    
    init(name: String, car: Int, border: Int, timer: Int) {
        self.name = name
        self.car = car
        self.border = border
        self.timer = timer
    }
    
}


//final class ArraySave: Codable {
//    var array: [Parameter]
//    
//    init(array: [Parameter]) {
//        self.array = array
//    }
//}

