//
//  Habit.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import Foundation

extension Habit {
    static let samples: [Habit] = [
        Habit(name: "Reading", checkIns: [.now]),
        Habit(
            name: "Running",
            checkIns: [.now, .now.previousDay, .now.previousDay.previousDay]
        ),
        Habit(name: "Swimming", checkIns: []),
    ]
}

struct Habit: Identifiable, Hashable {
    let id = UUID()
  
    var name: String
    var checkIns: [Date]
  
    func currentStreak() -> Int {
        let checkInDays = Set(self.checkIns.map(\.startOfDay))
    
        var streak = 0
        var day = Date.now.startOfDay
    
        if !checkInDays.contains(day) {
            day = day.previousDay
        }
    
        while checkInDays.contains(day) {
            streak += 1
            day = day.previousDay
        }
    
        return streak
    }
}
