//
//  ContentView.swift
//  HabitTracker
//
//  Created by 1 on 17.08.2026.
//

import SwiftUI //library for u interface
import SwiftData //libralry for work with local db

struct ContentView: View{ //structura contenview realizuet protocol View
    @Environment(\.modelContext) private var modelContext//конекст бд для управління
    @Query private var habits: [Habit]
    @State private var isShowingAddSheet = false
    var body: some View {
        NavigationStack {
            List{// якщо пусто то заглушка
                if habits.isEmpty {
                    ContentUnavailableView(
                        "Нема звичок", systemImage:"checkmark.seal",description: Text( "Нажміть  +,щоб додати звичку"))
                }else{//перебор звичок
                    ForEach(habits) { habit in
                        HStack {
                            Image(systemName: habit.icon)//іконка
                                .font(.title2)
                                .foregroundColor(.blue)
                            VStack(alignment:.leading){//назва
                                Text(habit.title).font(.headline)
                                if habit.streakCount > 0 {
                                    HStack(spacing: 4){
                                        Image(systemName: "flame.fill").foregroundColor(.orange)
                                        Text("\(habit.streakCount)")
                                            .font(.subheadline)
                                            .foregroundColor(.orange)
                                    }
                                }
                            }
                            Spacer()
                            Button{//нопка для відмітки за день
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
                    .onDelete(perform: deleteHabits)//видалення звичок свайпом
                }
            }
            .navigationTitle("Мої звички")
            .toolbar{
                ToolbarItem(placement: .primaryAction){//кнопка добавлення в правому кутку
                    Button{
                        isShowingAddSheet = true
                    }label:{
                        Image(systemName: "plus")
                    }
                }
            }
        }
        .sheet(isPresented: $isShowingAddSheet){
            AddHabitView()
        }
    }// end of body View
    //тестова звичка
    private func addSampleHabit(){
        let newHabit = Habit(title: "Пити воду", icon: "drop.fill")
        modelContext.insert(newHabit)
    }
    //видалення вибраних ел-тів
    private func deleteHabits(offsets: IndexSet) {
        for index in offsets{
            modelContext.delete(habits[index])
        }
    }
} // кінець структури
    #Preview {//передпросмотр для тестування
        ContentView()
            .modelContainer(for: Habit.self, inMemory:true)
    }
    

