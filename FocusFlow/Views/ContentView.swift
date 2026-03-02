import SwiftUI

struct ContentView: View {
    
    @StateObject private var viewModel = HabitViewModel()
    @State private var newHabitName = ""
    @State private var newInterval = ""
    
    var body: some View {
        NavigationStack {
            ScrollView {
                VStack(spacing: 20) {
                    
                    // MARK: Add Habit Card
                    VStack(spacing: 12) {
                        
                        Text("Add New Habit")
                            .font(.headline)
                            .frame(maxWidth: .infinity, alignment: .leading)
                        
                        TextField("Habit name", text: $newHabitName)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            .accessibilityIdentifier("Habit name")
                        
                        TextField("Interval (minutes)", text: $newInterval)
                            .keyboardType(.numberPad)
                            .padding()
                            .background(Color(.systemGray6))
                            .cornerRadius(12)
                            .accessibilityIdentifier("Interval (minutes)")
                        
                        Button {
                            let trimmedName = newHabitName.trimmingCharacters(in: .whitespaces)
                            let trimmedInterval = newInterval.trimmingCharacters(in: .whitespaces)
                            
                            guard let interval = Int(trimmedInterval),
                                  !trimmedName.isEmpty else { return }
                            
                            viewModel.addHabit(name: trimmedName, intervalMinutes: interval)
                            
                            newHabitName = ""
                            newInterval = ""
                        } label: {
                            Text("Add Habit")
                                .frame(maxWidth: .infinity)
                                .padding()
                                .background(Color.blue)
                                .foregroundColor(.white)
                                .cornerRadius(12)
                        }
                        .accessibilityIdentifier("Add Habit")
                    }
                    .padding()
                    .background(Color.white)
                    .cornerRadius(20)
                    .shadow(color: .black.opacity(0.05), radius: 10)
                    
                    
                    // MARK: Habit List
                    ForEach(viewModel.habits) { habit in
                        
                        VStack(alignment: .leading, spacing: 12) {
                            
                            HStack {
                                Text(habit.name)
                                    .font(.title3)
                                    .bold()
                                
                                Spacer()
                                
                                Toggle("", isOn: Binding(
                                    get: { habit.isEnabled },
                                    set: { _ in viewModel.toggleHabit(habit) }
                                ))
                                .labelsHidden()
                            }
                            
                            Text("Every \(habit.intervalMinutes) minutes")
                                .font(.subheadline)
                                .foregroundColor(.gray)
                            
                            HStack {
                                Text("🔥 Streak: \(habit.streakCount)")
                                    .font(.subheadline)
                                
                                Spacer()
                                
                                Button("Complete") {
                                    viewModel.completeHabit(habit)
                                }
                                .buttonStyle(.borderedProminent)
                            }
                        }
                        .padding()
                        .background(
                            RoundedRectangle(cornerRadius: 20)
                                .fill(Color(.systemGray6))
                        )
                    }
                }
                .padding()
            }
            .background(Color(.systemGroupedBackground))
            .navigationTitle("FocusFlow")
        }
    }
}
