//
//  SaveLoadManager.swift
//  DiplomWork Race Game
//
//  Created by Apple on 10.12.25.
//

import Foundation
import UIKit

enum Keys: String {
    case text
//    case name
//    case car
//    case border
    case parameters
    case photoName
    case result
    case arrayParameters
    case currentPlayResultSwitch
}

final class SaveLoadManager {
    private let defaults = UserDefaults.standard
    //MARK: save once UserDefaults
    func save (_ text: String) {
        defaults.set(text, forKey: Keys.text.rawValue)
    }
    
    func load (for keys: Keys) -> String? {
        return defaults.string(forKey: keys.rawValue)
    }
    //MARK: save class object User Defaults
    func saveDefaults(_ parameters: Parameter){
        UserDefaults.standard.set(encodable: parameters, for: Keys.parameters.rawValue)
    }
    
    func loadDefaults() -> Parameter?{
        UserDefaults.standard.get(decodableType: Parameter.self, for: Keys.parameters.rawValue)
    }
    //MARK: save in FileManager big data
    func saveImage(image: UIImage) -> String? {
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {return nil}
        
        let fileName = UUID().uuidString
        let fileUrl = directory.appendingPathComponent(fileName)
        
        guard let data = image.pngData() else {return nil}
        
        do {
            try? data.write(to: fileUrl)
            return fileName
        } catch let error {
            print(error.localizedDescription)
            return nil
        }
    }
    
    func loadImage(name: String) -> UIImage?{
        guard let directory = FileManager.default.urls(for: .documentDirectory, in: .userDomainMask).first else {return nil}
        let fileURL = directory.appendingPathComponent(name)
        
        return UIImage(contentsOfFile: fileURL.path)
    }
    //MARK: Save photo name
    func savePhotoName(_ name: String){
        defaults.set(name, forKey: Keys.photoName.rawValue)
    }
    
    func loadPhotoName(for keys: Keys) -> String?{
        return defaults.string(forKey: keys.rawValue)
    }
    //MARK: я хуй знает, но если заработает, ебать я фартовый)))
    func saveArrayTry(_ parameters: [Parameter]){
        UserDefaults.standard.set(encodable: parameters, for: Keys.arrayParameters.rawValue)
    }
    
    func loadArrayTry()-> [Parameter]?{
        UserDefaults.standard.get(decodableType: [Parameter].self, for: Keys.arrayParameters.rawValue)
    }
    
    //MARK: save for Results ana Game func
    
    func saveSwitch (for key: String){
        defaults.set(key, forKey: Keys.currentPlayResultSwitch.rawValue)
    }
    
    func loadSwitch (for keys: Keys) -> String? {
        return defaults.string(forKey: keys.rawValue)
    }
    
  
}

