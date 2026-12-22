//
//  Habit.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import Foundation

struct Habit {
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
