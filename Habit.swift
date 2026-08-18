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
    var isCompletedToday: Bool//status of habit
    var createAt:Date//date of creation habit
    
    init(//initalization  metod who creatin when new user is created
        id: UUID = UUID(),
        title: String,
        icon: String = "star.fill",
        isCompletedToday: Bool = false,
        createAt: Date = Date()
    )
    {
        self.id = UUID() //genereting unical id
        self.title = title //fild of object
        self.icon = icon //give icon
        self.isCompletedToday = isCompletedToday //status
        self.createAt = createAt //data time
    }
}
