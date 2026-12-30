//
//  Habit.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import Foundation
import SwiftData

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

@Model
final class Habit {
    var name: String
    
    @Relationship(deleteRule: .cascade, inverse: \CheckIn.habit)
    var checkIns: [CheckIn]

    init(name: String, checkIns: [Date] = []) {
        self.name = name
        self.checkIns = checkIns.map{CheckIn(date: $0)}
    }

    var isDoneToday: Bool {
        let today = Date.now.startOfDay
        return self.checkIns.contains {
            $0.date.startOfDay == today
        }
    }

    func currentStreak(asOf now: Date = .now, calendar: Calendar = .current) -> Int {
        let checkInDays = Set(self.checkIns.map{
            calendar.startOfDay(for: $0.date)
        })

        var streak = 0
        var day = calendar.startOfDay(for: now)

        if !checkInDays.contains(day) {
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }

        while checkInDays.contains(day) {
            streak += 1
            day = calendar.date(byAdding: .day, value: -1, to: day)!
        }

        return streak
    }

    func toggleToday() {
        if self.isDoneToday {
            let today = Date.now.startOfDay
            for checkIn in checkIns {
                if checkIn.date.startOfDay == today {
                    modelContext?.delete(checkIn)
                }
            }
        } else {
            self.checkIns.append(CheckIn(date: .now))
        }
    }
}
