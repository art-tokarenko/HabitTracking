//
//  Habit.swift
//  HabitTracker
//
//  Created by 1 on 17.08.2026.
//

import Foundation //librali for basic types data
import SwiftData // for integration with local database
@Model //make entety from class SwiwtData making table
final class Habit: Identifiable { //makin class 'final ' forbid makin children of this table
    var id: UUID //unic id
    var title: String//name of habit
    var icon: String//name of system icon
    var createAt:Date//date of creation habit
    
    var lastCompletedDate: Date?
    var streakCount: Int
    
    var isCompletedToday: Bool {
        get{
            guard let lastCompletedDate else {return false}
            return Calendar.current.isDateInToday(lastCompletedDate)
        }
        set{
            if newValue {
                lastCompletedDate = Date()
            }else{
                lastCompletedDate = nil
            }
        }
    }
    
    
    
    init(//initalization  metod who creatin when new user is created
        id: UUID = UUID(),
        title: String,
        icon: String = "star.fill",
        isCompletedToday: Bool = false,
        createAt: Date = Date()
        streakCount: Int = 0
        
    )
    {
        self.id = id //genereting unical id
        self.title = title //fild of object
        self.icon = icon //give icon
        self.createAt = createAt //data time
        sel.streakCount = streakCount
    }
    private func updateStreakOnCompletetion(){
        guard let lastCompletedDate else {
            streakCount = 1
            return
        }
        if Calendar.current.isDateInToday(lastCompletedDate) {return}
        if Calendar.current.isDateInYesterday(lastCompletedDate) {
            streakCount += 1
        }else{
            streakCount = 1
        }
    }
}
