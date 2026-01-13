import Foundation
import SwiftData

@Model
final class TaskItem {
    var id: UUID
    var title: String
    var notes: String?
    var status: String // "active" or "done"
    var createdAt: Date
    var completedAt: Date?
    var dueDate: Date?
    var durationMinutes: Int?
    var priority: Int // 0-3
    var category: String // "task", "general", "development", "routine"
    @Relationship(deleteRule: .nullify, inverse: \ProjectItem.tasks) var project: ProjectItem?
    
    init(
        id: UUID = UUID(),
        title: String,
        notes: String? = nil,
        status: String = "active",
        createdAt: Date = Date(),
        completedAt: Date? = nil,
        dueDate: Date? = nil,
        durationMinutes: Int? = nil,
        priority: Int = 1,
        category: String = "task",
        project: ProjectItem? = nil
    ) {
        self.id = id
        self.title = title
        self.notes = notes
        self.status = status
        self.createdAt = createdAt
        self.completedAt = completedAt
        self.dueDate = dueDate
        self.durationMinutes = durationMinutes
        self.priority = priority
        self.category = category
        self.project = project
    }
    
    var isActive: Bool {
        status == "active"
    }
}
