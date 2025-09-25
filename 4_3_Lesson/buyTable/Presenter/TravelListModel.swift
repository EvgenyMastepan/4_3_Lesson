//
//  TravelListModel.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

protocol TravelListModelProtocol: AnyObject {
    func reloadTable()
    func insertRow(at index: Int)
    func showError(_ message: String)
    func updateRow(at index: Int)
}

class TravelListModel {
    private weak var view: TravelListModelProtocol?
    
    private var items: [TravelItem] = [
        TravelItem(name: "Мотоцикл BMW R1250GS", isCompleted: false),
        TravelItem(name: "Навигатор Garmin Zumo XT", isCompleted: false),
        TravelItem(name: "Палатка 2-местная", isCompleted: false),
        TravelItem(name: "Спальник -10°C", isCompleted: false),
        TravelItem(name: "Ремкомплект для мотоцикла", isCompleted: false),
        TravelItem(name: "Международные права", isCompleted: false),
        TravelItem(name: "Аптечка первой помощи", isCompleted: false),
        TravelItem(name: "Пауэрбанк 30000mAh", isCompleted: false),
        TravelItem(name: "Водонепроницаемые кофры", isCompleted: false),
        TravelItem(name: "Спутниковый телефон", isCompleted: false)
    ]

    init(view: TravelListModelProtocol) {
        self.view = view
    }
    
    var itemsCount: Int {
        return items.count
    }
    
    func item(at index: Int) -> TravelItem {
        return items[index]
    }
    
    func addItem(_ name: String) {
        guard !name.trimmingCharacters(in: .whitespaces).isEmpty else {
            view?.showError("Название не может быть пустым")
            return
        }
        
        let newItem = TravelItem(name: name)
        items.append(newItem)
        view?.insertRow(at: items.count - 1)
    }
    
    func toggleItem(at index: Int) {
        items[index].isCompleted.toggle()
        view?.updateRow(at: index)
    }
    
    func deleteItem(at index: Int) {
        items.remove(at: index)
        view?.reloadTable()
    }
    
    func canDeleteItem(at index: Int) -> Bool {
        return !items[index].isCompleted
    }
}
