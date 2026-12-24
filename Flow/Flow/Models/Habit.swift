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
    var checkIns: [Date]

    init(name: String, checkIns: [Date]) {
        self.name = name
        self.checkIns = checkIns
    }

    var isDoneToday: Bool {
        let today = Date.now.startOfDay
        return self.checkIns.contains {
            $0.startOfDay == today
        }
    }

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

    func toggleToday() {
        if self.isDoneToday {
            let today = Date.now.startOfDay
            self.checkIns.removeAll(where: {
                $0.startOfDay == today
            })
        } else {
            self.checkIns.append(Date.now)
        }
    }
}
