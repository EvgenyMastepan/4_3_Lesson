//
//  ViewControllerModel.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

protocol ViewControllerModelProtocol: AnyObject {
    func updateDigit(_ value: Int)
}

protocol ViewControllerModelDelegate: AnyObject {
    var digitLabel: UILabel { get }
}

class ViewControllerModel {
    private var currentValue: Int = 314 {
        didSet {
            view?.updateDigit(currentValue)
        }
    }
    
    private weak var view: ViewControllerModelProtocol?
    
    init(view: ViewControllerModelProtocol) {
        self.view = view
    }
    
    func viewDidLoad() {
        view?.updateDigit(currentValue)
    }
    func decreaseButtonTapped() {
        currentValue -= 1
    }
    func increaseButtonTapped() {
        currentValue += 1
    }
    func setInitialValue(_ value: Int) {
        currentValue = value
    }
    
}
