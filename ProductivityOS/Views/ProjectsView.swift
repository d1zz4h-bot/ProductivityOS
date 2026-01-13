import SwiftUI
import SwiftData

struct ProjectsView: View {
    @Query(sort: [SortDescriptor<ProjectItem>(\.createdAt, order: .reverse)]) private var projects: [ProjectItem]
    @State private var showingAddProject = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(projects) { project in
                    NavigationLink(destination: ProjectDetailView(project: project)) {
                        VStack(alignment: .leading, spacing: 4) {
                            Text(project.title)
                                .font(.headline)
                            if let context = project.context, !context.isEmpty {
                                Text(context)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                            }
                            HStack {
                                Text("\(project.activeTasks.count) active")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                                if !project.completedTasks.isEmpty {
                                    Text("• \(project.completedTasks.count) completed")
                                        .font(.caption2)
                                        .foregroundColor(.secondary)
                                }
                            }
                        }
                    }
                }
            }
            .navigationTitle("Projects")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddProject = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddProject) {
                AddProjectView()
            }
        }
    }
}

struct ProjectDetailView: View {
    @Environment(\.modelContext) private var modelContext
    let project: ProjectItem
    @State private var showingAddTask = false
    
    var activeTasks: [TaskItem] {
        project.activeTasks.sorted { task1, task2 in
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
    
    var completedTasks: [TaskItem] {
        project.completedTasks.sorted { task1, task2 in
            if let completed1 = task1.completedAt, let completed2 = task2.completedAt {
                return completed1 > completed2
            }
            return false
        }
    }
    
    var body: some View {
        List {
            if let context = project.context, !context.isEmpty {
                Section {
                    Text(context)
                        .font(.body)
                } header: {
                    Text("Context")
                }
            }
            
            Section {
                if activeTasks.isEmpty {
                    Text("No active tasks")
                        .foregroundColor(.secondary)
                        .font(.caption)
                } else {
                    ForEach(activeTasks) { task in
                        TaskRowView(task: task)
                    }
                }
            } header: {
                Text("Active Tasks")
            }
            
            if !completedTasks.isEmpty {
                Section {
                    ForEach(completedTasks) { task in
                        VStack(alignment: .leading, spacing: 4) {
                            Text(task.title)
                                .font(.headline)
                                .strikethrough()
                            if let notes = task.notes, !notes.isEmpty {
                                Text(notes)
                                    .font(.caption)
                                    .foregroundColor(.secondary)
                                    .lineLimit(2)
                            }
                            if let completedAt = task.completedAt {
                                Text("Completed: \(completedAt, style: .date)")
                                    .font(.caption2)
                                    .foregroundColor(.secondary)
                            }
                        }
                    }
                } header: {
                    Text("History")
                }
            }
        }
        .navigationTitle(project.title)
        .toolbar {
            ToolbarItem(placement: .navigationBarTrailing) {
                Button(action: { showingAddTask = true }) {
                    Image(systemName: "plus")
                }
            }
        }
        .sheet(isPresented: $showingAddTask) {
            AddTaskView(category: "task", project: project)
        }
    }
}

struct AddProjectView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var context = ""
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Project Details") {
                    TextField("Title", text: $title)
                    TextField("Context", text: $context, axis: .vertical)
                        .lineLimit(3...6)
                }
            }
            .navigationTitle("New Project")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveProject()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func saveProject() {
        let project = ProjectItem(
            title: title,
            context: context.isEmpty ? nil : context
        )
        modelContext.insert(project)
        try? modelContext.save()
        dismiss()
    }
}
