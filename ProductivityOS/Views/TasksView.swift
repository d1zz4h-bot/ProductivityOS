import SwiftUI
import SwiftData

struct TasksView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(
        filter: #Predicate<TaskItem> { $0.status == "active" && $0.category == "task" },
        sort: [
            SortDescriptor<TaskItem>(\.priority, order: .reverse),
            SortDescriptor<TaskItem>(\.createdAt, order: .forward)
        ]
    ) private var allTasks: [TaskItem]
    
    var tasks: [TaskItem] {
        allTasks.sorted { task1, task2 in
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
    }
    
    @State private var showingAddTask = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(tasks) { task in
                    TaskRowView(task: task)
                }
            }
            .navigationTitle("Tasks")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddTask = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView(category: "task")
            }
        }
    }
}

struct TaskRowView: View {
    @Environment(\.modelContext) private var modelContext
    let task: TaskItem
    @State private var showingEdit = false
    
    var body: some View {
        VStack(alignment: .leading, spacing: 4) {
            HStack {
                Text(task.title)
                    .font(.headline)
                Spacer()
                if let dueDate = task.dueDate {
                    Text(dueDate, style: .date)
                        .font(.caption)
                        .foregroundColor(.secondary)
                }
            }
            
            if let notes = task.notes, !notes.isEmpty {
                Text(notes)
                    .font(.caption)
                    .foregroundColor(.secondary)
                    .lineLimit(2)
            }
            
            HStack {
                if task.durationMinutes != nil {
                    Label("\(task.durationMinutes!) min", systemImage: "clock")
                        .font(.caption2)
                        .foregroundColor(.secondary)
                }
                Spacer()
                PriorityBadge(priority: task.priority)
            }
        }
        .swipeActions(edge: .trailing, allowsFullSwipe: false) {
            Button(role: .destructive) {
                deleteTask()
            } label: {
                Label("Delete", systemImage: "trash")
            }
            
            Button {
                completeTask()
            } label: {
                Label("Complete", systemImage: "checkmark")
            }
            .tint(.green)
        }
        .swipeActions(edge: .leading) {
            Button {
                showingEdit = true
            } label: {
                Label("Edit", systemImage: "pencil")
            }
            .tint(.blue)
        }
        .sheet(isPresented: $showingEdit) {
            EditTaskView(task: task)
        }
    }
    
    private func completeTask() {
        task.status = "done"
        task.completedAt = Date()
        try? modelContext.save()
    }
    
    private func deleteTask() {
        modelContext.delete(task)
        try? modelContext.save()
    }
}

struct PriorityBadge: View {
    let priority: Int
    
    var body: some View {
        HStack(spacing: 2) {
            ForEach(0..<4) { index in
                Circle()
                    .fill(index < priority ? Color.orange : Color.gray.opacity(0.3))
                    .frame(width: 6, height: 6)
            }
        }
    }
}
