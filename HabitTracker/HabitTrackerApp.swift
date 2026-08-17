//
//  HabitTrackerApp.swift
//  HabitTracker
//
//  Created by 1 on 17.08.2026.
//

import SwiftData
import SwiftUI

@main
struct HabitTrackerApp: App {
    var body: some Scene {
        
        WindowGroup{
         ContentView()
        }
        .modelContainer(for: Habit.self)
    }
    
}
