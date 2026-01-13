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
        let predicate: Predicate<TaskItem>
        
        if let category = category, let project = project {
            predicate = #Predicate<TaskItem> { task in
                task.status == "active" && task.category == category && task.project?.id == project.id
            }
        } else if let category = category {
            predicate = #Predicate<TaskItem> { task in
                task.status == "active" && task.category == category
            }
        } else if let project = project {
            predicate = #Predicate<TaskItem> { task in
                task.status == "active" && task.project?.id == project.id
            }
        } else {
            predicate = #Predicate<TaskItem> { task in
                task.status == "active"
            }
        }
        
        let descriptor = FetchDescriptor<TaskItem>(
            predicate: predicate,
            sortBy: [
                SortDescriptor<TaskItem>(\.priority, order: .reverse),
                SortDescriptor<TaskItem>(\.createdAt, order: .forward)
            ]
        )
        
        do {
            let tasks = try modelContext.fetch(descriptor)
            return tasks.sorted { task1, task2 in
                if let due1 = task1.dueDate, let due2 = task2.dueDate {
                    return due1 < due2
                } else if task1.dueDate != nil {
                    return true
                } else if task2.dueDate != nil {
                    return false
                }
                if task1.priority != task2.priority {
                    return task1.priority > task2.priority
                }
                return task1.createdAt < task2.createdAt
            }
        } catch {
            return []
        }
    }
    
    func fetchAllProjects() -> [ProjectItem] {
        let descriptor = FetchDescriptor<ProjectItem>(
            sortBy: [SortDescriptor<ProjectItem>(\.createdAt, order: .reverse)]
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
            sortBy: [SortDescriptor<RoutineItem>(\.title, order: .forward)]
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
