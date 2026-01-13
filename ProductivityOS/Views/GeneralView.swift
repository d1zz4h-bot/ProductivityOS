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
    ) private var tasks: [TaskItem]
    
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
