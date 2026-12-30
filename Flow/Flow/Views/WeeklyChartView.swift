//
//  WeeklyChartView.swift
//  Flow
//
//  Created by Rudi Muliawan on 30/12/26.
//

import Charts
import SwiftUI

struct WeeklyChartView: View {
    let habits: [Habit]

    private var days: [Date] {
        (0..<7).reversed().map { offset in
            Calendar.current.date(
                byAdding: .day,
                value: -offset,
                to: Date.now.startOfDay
            )!
        }
    }

    private func doneCount(on day: Date) -> Int {
        return self.habits.filter({
            $0.checkIns.contains {
                $0.date.startOfDay == day
            }
        }).count
    }

    var body: some View {
        let counts = days.map { day in
            (day: day, count: doneCount(on: day))
        }

        Chart(counts, id: \.day) { item in
            BarMark(
                x: .value("Day", item.day, unit: .day),
                y: .value("Done", item.count)
            )
        }
        .frame(height: 160)
    }
}

#Preview {
    WeeklyChartView(habits: [
        Habit(name: "Reading", checkIns: [.now]),
        Habit(
            name: "Running",
            checkIns: [.now, .now.previousDay, .now.previousDay.previousDay]
        ),
        Habit(name: "Swimming", checkIns: []),
    ])
}
