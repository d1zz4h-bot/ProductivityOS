import SwiftUI
import SwiftData

struct AddTaskView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @Query(sort: [SortDescriptor<ProjectItem>(\.title, order: .forward)]) private var projects: [ProjectItem]
    
    let category: String
    let project: ProjectItem?
    
    @State private var title = ""
    @State private var notes = ""
    @State private var dueDate: Date?
    @State private var hasDueDate = false
    @State private var durationMinutes: String = ""
    @State private var priority = 1
    @State private var selectedProject: ProjectItem?
    
    init(category: String, project: ProjectItem? = nil) {
        self.category = category
        self.project = project
        _selectedProject = State(initialValue: project)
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
                
                if category == "task" {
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
            .navigationTitle("New Task")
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
        let task = TaskItem(
            title: title,
            notes: notes.isEmpty ? nil : notes,
            dueDate: hasDueDate ? dueDate : nil,
            durationMinutes: Int(durationMinutes),
            priority: priority,
            category: category,
            project: selectedProject
        )
        modelContext.insert(task)
        try? modelContext.save()
        dismiss()
    }
}
