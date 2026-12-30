//
//  FlowTest.swift
//  FlowTest
//
//  Created by Rudi Muliawan on 27/12/26.
//

import Foundation
import Testing
@testable import Flow

@MainActor
struct FlowTest {
    
    private func date(_ day: Int, _ hour: Int, _ minute: Int, in calendar: Calendar = .current) -> Date {
        let components = DateComponents(
            year: 2026, month: 12, day: day, hour: hour, minute: minute
        )
        return calendar.date(from: components)!
    }

    private func calendar(_ id: String) -> Calendar {
        var calendar = Calendar(identifier: .gregorian)
        calendar.timeZone = TimeZone(identifier: id)!
        return calendar
    }

    @Test func streakIsZeroWithoutCheckIns() {
        let habit = Habit(name: "Reading")
        #expect(habit.currentStreak() == 0)
    }
    
    @Test func streakTreeDaysInARow() {
        let habit = Habit(name: "Strength Training")
        habit.checkIns.append(CheckIn(date: .now))
        habit.checkIns.append(CheckIn(date: .now.previousDay))
        habit.checkIns.append(CheckIn(date: .now.previousDay.previousDay))
        #expect(habit.currentStreak() == 3)
    }
    
    @Test func streakCountsConsecutiveDays() {
        let habit = Habit(name: "Strength Training")
        habit.checkIns.append(CheckIn(date: .now))
        habit.checkIns.append(CheckIn(date: .now.previousDay))
        habit.checkIns.append(CheckIn(date: .now.previousDay.previousDay))
        #expect(habit.currentStreak() == 3)
    }
    
    @Test func streakStopsAtMissedDay() {
        let habit = Habit(name: "Strength Training")
        habit.checkIns.append(CheckIn(date: .now))
        habit.checkIns.append(CheckIn(date: .now.previousDay.previousDay))
        #expect(habit.currentStreak() == 1)
    }
    
    @Test func streakContinuesAcrossMidnight() {
        let habit = Habit(
            name: "Reading",
            checkIns: [date(26, 23, 59), date(27, 0, 1)]
        )
        #expect(habit.currentStreak(asOf: date(27, 0, 1)) == 2)
        
        habit.checkIns.append(CheckIn(date: date(28, 0, 1)))
        habit.checkIns.append(CheckIn(date: date(29, 0, 1)))
        #expect(habit.currentStreak(asOf: date(29, 0, 1)) == 4)
    }

    @Test func streakIsSameInJakartaAndTokyoAtNoon() {
        let jakarta = calendar("Asia/Jakarta")
        let tokyo = calendar("Asia/Tokyo")

        let first = date(26, 12, 0, in: jakarta)
        let second = date(27, 12, 0, in: jakarta)
        let habit = Habit(name: "Reading", checkIns: [first, second])

        #expect(habit.currentStreak(asOf: second, calendar: jakarta) == 2)
        #expect(habit.currentStreak(asOf: second, calendar: tokyo) == 2)
    }

    @Test func lateNightCheckInBreaksStreakInTokyo() {
        let jakarta = calendar("Asia/Jakarta")
        let tokyo = calendar("Asia/Tokyo")

        let morning = date(26, 8, 0, in: jakarta)
        let lateNight = date(27, 23, 30, in: jakarta)
        let habit = Habit(name: "Reading", checkIns: [morning, lateNight])

        #expect(habit.currentStreak(asOf: lateNight, calendar: jakarta) == 2)
        #expect(habit.currentStreak(asOf: lateNight, calendar: tokyo) == 1)
    }
}
