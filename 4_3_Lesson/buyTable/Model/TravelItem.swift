//
//  TravelItem.swift
//  4_3_Lesson
//
//  Created by Evgeny Mastepan on 25.09.2025.
//

import UIKit

struct TravelItem {
    var id = UUID().uuidString
    let name: String
    var isCompleted: Bool = false
    var createdAt = Date()
}
