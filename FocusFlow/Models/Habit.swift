import Foundation

struct Habit: Identifiable, Codable, Equatable {
    let id: UUID
    var name: String
    var intervalMinutes: Int
    var isEnabled: Bool
    var streakCount: Int
    var lastCompletedDate: Date?
    
    init(
        id: UUID = UUID(),
        name: String,
        intervalMinutes: Int,
        isEnabled: Bool = true,
        streakCount: Int = 0,
        lastCompletedDate: Date? = nil
    ) {
        self.id = id
        self.name = name
        self.intervalMinutes = intervalMinutes
        self.isEnabled = isEnabled
        self.streakCount = streakCount
        self.lastCompletedDate = lastCompletedDate
    }
}
