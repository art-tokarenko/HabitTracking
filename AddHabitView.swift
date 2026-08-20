//
//  AddHabitView.swift
//  HabitTracker
//
//  Created by 1 on 19.08.2026.
//

import SwiftUI
import SwiftData 
//це екран додавання нової звички віндозволяє ввести навзву та вибрати іконку і зберегти локально в базу

struct AddHabitView: View {
    @Environment(\.modelContext) private var modelContext  // нададоступ до базиданих
    @Environment(\.dismiss) var dismiss//закртити текущий єкран
    @State private var habitTitle: String = ""//звязує те що водимо з перемінною
    @State private var selectedIcon: String = "start.fill"// іконка за щамовченям
    
    let availableIcond: [String] = [//масив іконок в доступі
        "star.fill","heart.fill","bolt.fill","drop.fill","leaf.fill","pills.fill","figure.run","book.fill","guitars.fill","bicycle","brain.head.profile"
    ]
    
    
    //інтерфейс
    var body: some View {
        NavigationStack{//відображення заголовку кнопок зверху
            Form{
                //ввід назви
                Section(header: Text("Назва звички")){
                    TextField("Ранкова Зарядка",text:$habitTitle)
                }
                //вибір іконки
                Section(header: Text("Оберіть іконку")) {
                    ScrollView(.horizontal, showsIndicators: false) {
                        HStack(spacing: 15){
                            ForEach(availableIcond, id: \.self) { iconName in
                                Image(systemName: iconName)
                                    .font(.title)
                                    .foregroundColor(selectedIcon == iconName ? .blue :  .gray)
                                    .padding(10)
                                    .background(selectedIcon == iconName ? Color.blue.opacity(0.1) : Color.clear)
                                    .cornerRadius(10)
                                    .onTapGesture {
                                        selectedIcon = iconName
                                    }
                                
                            }
                        }
                        .padding(.vertical,5)
                    }
                }
            }
            .navigationTitle("Nova zvithka")
           // .navigationBarTitleDisplayMode(.inline)
            .toolbar{
                ToolbarItem(placement: .cancellationAction) {
                    Button("skasuvaty"){
                        dismiss()
                    }
                }
                ToolbarItem(placement: .cancellationAction) {
                    Button("skasuvaty"){
                        addHabit()
                    }
                    .disabled(habitTitle.trimmingCharacters(in: .whitespaces).isEmpty)
                }
            }
        }
    }
    private func addHabit(){
        let cleanTitle = habitTitle.trimmingCharacters(in: .whitespaces)
        guard !cleanTitle.isEmpty else {return}
        
        let newHabit = Habit(title: cleanTitle, icon: selectedIcon)
        
        modelContext.insert(newHabit)
        dismiss()
    }
}
#Preview {
    AddHabitView()
        .modelContainer(for: Habit.self, inMemory: true)
}
