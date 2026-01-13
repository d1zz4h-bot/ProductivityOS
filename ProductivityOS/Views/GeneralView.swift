import SwiftUI
import SwiftData

struct GeneralView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(
        filter: #Predicate<TaskItem> { $0.status == "active" && $0.category == "general" },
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
            .navigationTitle("General")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddTask = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddTask) {
                AddTaskView(category: "general")
            }
        }
    }
}
