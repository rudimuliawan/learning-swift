//
//  FlowApp.swift
//  Flow
//
//  Created by Rudi Muliawan on 22/12/26.
//

import SwiftUI
import SwiftData

@main
struct FlowApp: App {
    var sharedModelContainer: ModelContainer = {
        let schema = Schema([
            Habit.self,
        ])
        let modelConfiguration = ModelConfiguration(schema: schema, isStoredInMemoryOnly: false)

        do {
            return try ModelContainer(for: schema, configurations: [modelConfiguration])
        } catch {
            fatalError("Could not create ModelContainer: \(error)")
        }
    }()

    var body: some Scene {
        WindowGroup {
            HabitListView()
        }
        .modelContainer(sharedModelContainer)
    }
}
