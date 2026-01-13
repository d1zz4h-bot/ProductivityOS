import SwiftUI
import SwiftData

struct EditTaskView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @Query(sort: [SortDescriptor<ProjectItem>(\.title, order: .forward)]) private var projects: [ProjectItem]
    
    let task: TaskItem
    
    @State private var title: String
    @State private var notes: String
    @State private var dueDate: Date?
    @State private var hasDueDate: Bool
    @State private var durationMinutes: String
    @State private var priority: Int
    @State private var selectedProject: ProjectItem?
    
    init(task: TaskItem) {
        self.task = task
        _title = State(initialValue: task.title)
        _notes = State(initialValue: task.notes ?? "")
        _dueDate = State(initialValue: task.dueDate)
        _hasDueDate = State(initialValue: task.dueDate != nil)
        _durationMinutes = State(initialValue: task.durationMinutes.map { String($0) } ?? "")
        _priority = State(initialValue: task.priority)
        _selectedProject = State(initialValue: task.project)
    }
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Task Details") {
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Options") {
                    Toggle("Due Date", isOn: $hasDueDate)
                    if hasDueDate {
                        DatePicker("Due Date", selection: Binding(
                            get: { dueDate ?? Date() },
                            set: { dueDate = $0 }
                        ), displayedComponents: .date)
                    }
                    
                    TextField("Duration (minutes)", text: $durationMinutes)
                        .keyboardType(.numberPad)
                    
                    Picker("Priority", selection: $priority) {
                        Text("Low").tag(0)
                        Text("Medium").tag(1)
                        Text("High").tag(2)
                        Text("Urgent").tag(3)
                    }
                }
                
                if task.category == "task" {
                    Section("Project") {
                        Picker("Project", selection: $selectedProject) {
                            Text("None").tag(nil as ProjectItem?)
                            ForEach(projects) { project in
                                Text(project.title).tag(project as ProjectItem?)
                            }
                        }
                    }
                }
            }
            .navigationTitle("Edit Task")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveTask()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func saveTask() {
        task.title = title
        task.notes = notes.isEmpty ? nil : notes
        task.dueDate = hasDueDate ? dueDate : nil
        task.durationMinutes = Int(durationMinutes)
        task.priority = priority
        task.project = selectedProject
        try? modelContext.save()
        dismiss()
    }
}
