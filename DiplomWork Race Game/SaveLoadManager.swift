//
//  SaveLoadManager.swift
//  DiplomWork Race Game
//
//  Created by Apple on 10.12.25.
//

import Foundation

enum Keys: String {
    case text
//    case name
//    case car
//    case border
    case parameters
}

final class SaveLoadManager {
    private let defaults = UserDefaults.standard
    
    func save (_ text: String) {
        defaults.set(text, forKey: Keys.text.rawValue)
    }
    
    func load (for keys: Keys) -> String? {
        return defaults.string(forKey: keys.rawValue)
    }
    
    func saveDefaults(_ parameters: Parameter){
        UserDefaults.standard.set(encodable: parameters, for: Keys.parameters.rawValue)
    }
    
    func loadDefaults() -> Parameter?{
        UserDefaults.standard.get(decodableType: Parameter.self, for: Keys.parameters.rawValue)
    }
}

