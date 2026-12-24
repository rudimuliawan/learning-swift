//
//  HabitStore.swift
//  Flow
//
//  Created by Rudi Muliawan on 23/12/26.
//

import Observation

@Observable
final class HabitStore {
    var habits = Habit.samples

    var doneCount: Int {
        return habits.filter({$0.isDoneToday}).count
    }
}
