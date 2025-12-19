//
//  Extensions+PeckerDelegate.swift
//  DiplomWork Race Game
//
//  Created by Apple on 15.12.25.
//

import UIKit

class RoadAnimationController: UIViewPropertyAnimator {
    var roadAnimator: UIViewPropertyAnimator?
    var pauseMotionController = 0
    var speedDurationForAnimation: TimeInterval = 3.0
}


//    var motionAnimator: UIViewPropertyAnimator?      //
//    var motionAnimator2: UIViewPropertyAnimator?     //
//    var motionAnimator3: UIViewPropertyAnimator?     //


//func motion(){
//
//        pauseMotionController = 1
//        roadFrameContainer.bringSubviewToFront(imageRoad)
//        roadFrameContainer.sendSubviewToBack(imageRoad3)
//        imageRoad.snp.remakeConstraints { make in
//            make.width.equalTo(roadFrameContainer.snp.width)
//            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
//            make.top.equalTo(roadFrameContainer.snp.bottom).inset(xPositionY)
//        }
//
//        motionAnimator = UIViewPropertyAnimator (duration: standartAnimationDuration, curve: .linear) {
//            self.view.layoutIfNeeded()
//        }
//            motionAnimator?.addCompletion { _ in
//            self.motion2()
//            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees)
//            self.arrayStartLoadTrees.removeAll()                  //Point
//            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad)
//            self.arrayObjectsOnRoad.removeAll()
//            self.globalFuncCreateTreesAndBorders()
//        }
//    }
