import Foundation
import SwiftData

@MainActor
class TaskService {
    let modelContext: ModelContext
    
    init(modelContext: ModelContext) {
        self.modelContext = modelContext
    }
    
    func createTask(
        title: String,
        notes: String? = nil,
        dueDate: Date? = nil,
        durationMinutes: Int? = nil,
        priority: Int = 1,
        category: String = "task",
        project: ProjectItem? = nil
    ) {
        let task = TaskItem(
            title: title,
            notes: notes,
            dueDate: dueDate,
            durationMinutes: durationMinutes,
            priority: priority,
            category: category,
            project: project
        )
        modelContext.insert(task)
        try? modelContext.save()
    }
    
    func completeTask(_ task: TaskItem) {
        task.status = "done"
        task.completedAt = Date()
        try? modelContext.save()
    }
    
    func deleteTask(_ task: TaskItem) {
        modelContext.delete(task)
        try? modelContext.save()
    }
    
    func fetchActiveTasks(category: String? = nil, project: ProjectItem? = nil) -> [TaskItem] {
        var descriptor = FetchDescriptor<TaskItem>(
            predicate: #Predicate { task in
                task.status == "active" &&
                (category == nil || task.category == category) &&
                (project == nil || task.project?.id == project?.id)
            },
            sortBy: [
                SortDescriptor(\.dueDate, order: .forward),
                SortDescriptor(\.priority, order: .reverse),
                SortDescriptor(\.createdAt, order: .forward)
            ]
        )
        
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            return []
        }
    }
    
    func fetchAllProjects() -> [ProjectItem] {
        let descriptor = FetchDescriptor<ProjectItem>(
            sortBy: [SortDescriptor(\.createdAt, order: .reverse)]
        )
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            return []
        }
    }
    
    func createProject(title: String, context: String? = nil) {
        let project = ProjectItem(title: title, context: context)
        modelContext.insert(project)
        try? modelContext.save()
    }
    
    func deleteProject(_ project: ProjectItem) {
        modelContext.delete(project)
        try? modelContext.save()
    }
    
    func fetchAllRoutines() -> [RoutineItem] {
        let descriptor = FetchDescriptor<RoutineItem>(
            sortBy: [SortDescriptor(\.title, order: .forward)]
        )
        do {
            return try modelContext.fetch(descriptor)
        } catch {
            return []
        }
    }
    
    func createRoutine(
        title: String,
        notes: String? = nil,
        scheduleType: String = "daily",
        preferredTime: String = "anytime"
    ) {
        let routine = RoutineItem(
            title: title,
            notes: notes,
            scheduleType: scheduleType,
            preferredTime: preferredTime
        )
        modelContext.insert(routine)
        try? modelContext.save()
    }
    
    func deleteRoutine(_ routine: RoutineItem) {
        modelContext.delete(routine)
        try? modelContext.save()
    }
}
