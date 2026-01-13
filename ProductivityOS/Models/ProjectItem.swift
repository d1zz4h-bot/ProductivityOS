import Foundation
import SwiftData

@Model
final class ProjectItem {
    var id: UUID
    var title: String
    var context: String?
    var createdAt: Date
    @Relationship(deleteRule: .cascade) var tasks: [TaskItem]?
    
    init(
        id: UUID = UUID(),
        title: String,
        context: String? = nil,
        createdAt: Date = Date(),
        tasks: [TaskItem] = []
    ) {
        self.id = id
        self.title = title
        self.context = context
        self.createdAt = createdAt
        self.tasks = tasks
    }
    
    var activeTasks: [TaskItem] {
        tasks?.filter { $0.isActive } ?? []
    }
    
    var completedTasks: [TaskItem] {
        tasks?.filter { !$0.isActive } ?? []
    }
}
