//
//  ContentView.swift
//  HabitTracker
//
//  Created by 1 on 17.08.2026.
//

import SwiftUI //library for u interface
import SwiftData //libralry for work with local db

struct ContentView: View{ //structura contenview realizuet protocol View
    @Environment(\.modelContext) private var modelContext
    @Query private var habits: [Habit]
    var body: some View {
        NavigationStack {
            List{
                if habits.isEmpty {
                    ContentUnavailableView(
                        "Нема звичок", systemImage:"checkmark.seal",description: Text( "Нажміть  +,щоб додати звичку"))
                }else{
                    ForEach(habits) { habit in
                        HStack {
                            Image(systemName: habit.icon)
                                .font(.title2)
                                .foregroundColor(.blue)
                            VStack(alignment:.leading){
                                Text(habit.title).font(.headline)
                            }
                            Spacer()
                            Button{
                                habit.isCompletedToday.toggle()
                            }label:
                            {
                                Image(systemName: habit.isCompletedToday ? "checkmark.circle.fill" : "circle")
                                    .font(.title2)
                                    .foregroundColor(habit.isCompletedToday ?.green: .gray)
                            }
                            .buttonStyle(.plain)
                            
                        }
                    }
                    .onDelete(perform: deleteHabits)
                }
            }
            .navigationTitle("Мої звички")
            .toolbar{
                ToolbarItem(placement: .primaryAction){
                    Button{
                        addSampleHabit()
                    }label:{
                        Image(systemName: "plus")
                    }
                }
            }
        }
    }// end of structura View
        
        private func addSampleHabit(){
            let newHabit = Habit(title: "Пити воду", icon: "drop.fill")
            modelContext.insert(newHabit)
        }
        private func deleteHabits(offsets: IndexSet) {
            for index in offsets{
                modelContext.delete(habits[index])
            }
        }
    }
    #Preview {
        ContentView()
            .modelContainer(for: Habit.self, inMemory:true)
    }
    

