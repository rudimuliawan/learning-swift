//
//  Untitled.swift
//  Flow
//
//  Created by Rudi Muliawan on 25/12/26.
//

import Foundation
import SwiftData

@Model
final class CheckIn {
    var date: Date
    var habit: Habit?
    
    init(date: Date) {
        self.date = date
    }
}
