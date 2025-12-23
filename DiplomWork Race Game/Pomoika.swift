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
// MARK: motions blocks which are replace by Property Animator

//    func motion(){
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
//        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
//            self.view.layoutIfNeeded()
//        } completion: { [weak self] _ in                                                               //изменения в попытке остановить анимацию 5 - проверка контроллера
//            guard let self = self else {return}
//            self.motion2()
//            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees)
//            self.arrayStartLoadTrees.removeAll()                  //Point
//            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad)
//            self.arrayObjectsOnRoad.removeAll()
//            self.globalFuncCreateTreesAndBorders()
//        }
//    }
    

//    func motion3(){
//
//        pauseMotionController = 2
//        roadFrameContainer.bringSubviewToFront(imageRoad2)
//        imageRoad2.snp.remakeConstraints { make in
//            make.width.equalTo(roadFrameContainer.snp.width)
//            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
//            make.top.equalTo(roadFrameContainer.snp.bottom)
//        }
//
//        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
//            self.view.layoutIfNeeded()
//        } completion: { [weak self] _ in                                                                 //изменения в попытке остановить анимацию 6 - проверка контроллера
//            guard let self = self else {return}
//            self.motion4()
//            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees2)
//            self.arrayStartLoadTrees2.removeAll()
//            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad2)
//            self.arrayObjectsOnRoad2.removeAll()
//            self.globalFuncCreateTreesAndBorders()
//        }
//    }
    

//    func motion5(){
//        roadFrameContainer.bringSubviewToFront(imageRoad3)
//
//        pauseMotionController = 3
//        imageRoad3.snp.remakeConstraints { make in
//            make.width.equalTo(roadFrameContainer.snp.width)
//            make.height.equalTo(screenHeight*coeficienteOfRoadLenght)
//            make.top.equalTo(roadFrameContainer.snp.bottom)
//        }
//
//        UIView.animate(withDuration: speedDurationForAnimation, delay: 0, options: .curveLinear) {
//            self.view.layoutIfNeeded()
//        } completion: { [weak self] _ in                                                                  //изменения в попытке остановить анимацию 7 - проверка контроллера
//            guard let self = self else {return}
//            self.motion6()
//            self.deleteTreeOrBorder(array: self.arrayStartLoadTrees3)
//            self.arrayStartLoadTrees3.removeAll()
//            self.deleteTreeOrBorder(array: self.arrayObjectsOnRoad3)
//            self.arrayObjectsOnRoad3.removeAll()
//            self.globalFuncCreateTreesAndBorders()
//
//        }
//    }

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

//            UIView.setAnimationsEnabled(false)



 
//                self.stopAllAnimationsNow()
//                UIView.setAnimationsEnabled(false)
//                self.deleteAllAnimation(view: self.view)
//                UIApplication.shared.windows.forEach { window in
//                        stopAnimations(in: window)
//                    }
 
//                MARK: HEREEEEEEE

//func restartGame(){
//    let newVC = ViewController2Game()
//        navigationController?.popViewController(animated: false)
//    navigationController?.pushViewController(newVC, animated: false)
//        let allViews = view.subviews
//        let containerViews = motionObjectContainer.subviews
//        let otherContainerViews = roadFrameContainer.subviews
//        let leftContainer = leftRoadContainer.subviews
//        let rightContainer = rightRoadContainer.subviews
//        leftContainer.forEach({$0.removeFromSuperview()})
//        rightContainer.forEach({$0.removeFromSuperview()})
//        containerViews.forEach({$0.removeFromSuperview()})
//        otherContainerViews.forEach({$0.removeFromSuperview()})
//        allViews.forEach({$0.removeFromSuperview()})
//
//        let allViewsConstraints = [allViews, containerViews, otherContainerViews, leftContainer, rightContainer]
//        for views in allViewsConstraints {
//            for constraint in views {
//                constraint.snp.removeConstraints()
//            }
//        }
//        arrayStartLoadTrees.removeAll()
//        arrayStartLoadTrees2.removeAll()
//        arrayStartLoadTrees3.removeAll()
//        arrayObjectsOnRoad.removeAll()
//        arrayObjectsOnRoad2.removeAll()
//        arrayObjectsOnRoad3.removeAll()
//
//        motionAnimatorSceneOne = nil
//        motionAnimatorSceneTwo = nil
//        motionAnimatorSceneThree = nil
//        motionAnimatorHatch = nil
//        motionAnimatorHole = nil
//        motionAnimatorCarOne = nil
//        motionAnimatorCarTwo = nil
//        someCarForRandomCarsInGame = nil
//        someCarForRandomCarsInGame2 = nil
//
//        seconds = 0
//        timerLabel.text = "\(seconds)"
//        pauseMotionController = 1
//        carCurrentLeftOffset = startCarOffsetInset + 40
//        carCurrentRightOffset = startCarOffsetInset + 60
//        speedDurationForAnimation = 3.0
//        durationForSpeedMotionForRotateCars = 3
//
//        timer = Timer()
//        timerLR = Timer()
//        intersectTimer = Timer()
//        timerRandomCarOne = Timer()
//        timerRandomCarTwo = Timer()
//
//        buttonStart.isHidden = false
//
//        self.firstStart()
//}
    

