import Foundation
import SwiftData

@Model
final class RoutineItem {
    var id: UUID
    var title: String
    var notes: String?
    var scheduleType: String // "daily", "weekdays", "custom"
    var preferredTime: String // "morning", "evening", "anytime"
    var isEnabled: Bool
    
    init(
        id: UUID = UUID(),
        title: String,
        notes: String? = nil,
        scheduleType: String = "daily",
        preferredTime: String = "anytime",
        isEnabled: Bool = true
    ) {
        self.id = id
        self.title = title
        self.notes = notes
        self.scheduleType = scheduleType
        self.preferredTime = preferredTime
        self.isEnabled = isEnabled
    }
}
