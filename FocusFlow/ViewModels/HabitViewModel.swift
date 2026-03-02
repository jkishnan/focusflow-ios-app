import Foundation
import Combine

final class HabitViewModel: ObservableObject {
    
    @Published private(set) var habits: [Habit] = []
    
    // MARK: - Habit Management
    
    func addHabit(name: String, intervalMinutes: Int) {
        let newHabit = Habit(name: name, intervalMinutes: intervalMinutes)
        habits.append(newHabit)
    }
    
    func removeHabit(at offsets: IndexSet) {
        for index in offsets {
            habits.remove(at: index)
        }
    }
    
    func toggleHabit(_ habit: Habit) {
        guard let index = habits.firstIndex(where: { $0.id == habit.id }) else { return }
        
        habits[index].isEnabled.toggle()
        
        if habits[index].isEnabled {
            NotificationManager.shared.scheduleNotification(for: habits[index])
        } else {
            NotificationManager.shared.cancelNotification(for: habits[index])
        }
    }
    
    func completeHabit(_ habit: Habit) {
        guard let index = habits.firstIndex(of: habit) else { return }
        
        let today = Calendar.current.startOfDay(for: Date())
        let lastCompletion = habits[index].lastCompletedDate
        
        if let lastCompletion = lastCompletion {
            let lastDay = Calendar.current.startOfDay(for: lastCompletion)
            
            if Calendar.current.dateComponents([.day], from: lastDay, to: today).day == 1 {
                habits[index].streakCount += 1
            } else if today > lastDay {
                habits[index].streakCount = 1
            }
        } else {
            habits[index].streakCount = 1
        }
        
        habits[index].lastCompletedDate = today
    }
}
