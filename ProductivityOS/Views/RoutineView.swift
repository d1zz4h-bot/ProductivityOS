import SwiftUI
import SwiftData

struct RoutineView: View {
    @Environment(\.modelContext) private var modelContext
    @Query(sort: [SortDescriptor<RoutineItem>(\.title, order: .forward)]) 
    private var routines: [RoutineItem]
    @State private var showingAddRoutine = false
    
    var body: some View {
        NavigationStack {
            List {
                ForEach(routines) { routine in
                    VStack(alignment: .leading, spacing: 4) {
                        HStack {
                            Text(routine.title)
                                .font(.headline)
                            Spacer()
                            if routine.isEnabled {
                                Image(systemName: "checkmark.circle.fill")
                                    .foregroundColor(.green)
                            } else {
                                Image(systemName: "circle")
                                    .foregroundColor(.gray)
                            }
                        }
                        
                        if let notes = routine.notes, !notes.isEmpty {
                            Text(notes)
                                .font(.caption)
                                .foregroundColor(.secondary)
                                .lineLimit(2)
                        }
                        
                        HStack {
                            Label(routine.scheduleType.capitalized, systemImage: "calendar")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                            Text("•")
                                .foregroundColor(.secondary)
                            Label(routine.preferredTime.capitalized, systemImage: "clock")
                                .font(.caption2)
                                .foregroundColor(.secondary)
                        }
                    }
                    .swipeActions(edge: .trailing, allowsFullSwipe: false) {
                        Button(role: .destructive) {
                            deleteRoutine(routine)
                        } label: {
                            Label("Delete", systemImage: "trash")
                        }
                    }
                }
            }
            .navigationTitle("Routine")
            .toolbar {
                ToolbarItem(placement: .navigationBarTrailing) {
                    Button(action: { showingAddRoutine = true }) {
                        Image(systemName: "plus")
                    }
                }
            }
            .sheet(isPresented: $showingAddRoutine) {
                AddRoutineView()
            }
        }
    }
    
    private func deleteRoutine(_ routine: RoutineItem) {
        modelContext.delete(routine)
        try? modelContext.save()
    }
}

struct AddRoutineView: View {
    @Environment(\.modelContext) private var modelContext
    @Environment(\.dismiss) private var dismiss
    
    @State private var title = ""
    @State private var notes = ""
    @State private var scheduleType = "daily"
    @State private var preferredTime = "anytime"
    
    var body: some View {
        NavigationStack {
            Form {
                Section("Routine Details") {
                    TextField("Title", text: $title)
                    TextField("Notes", text: $notes, axis: .vertical)
                        .lineLimit(3...6)
                }
                
                Section("Schedule") {
                    Picker("Schedule Type", selection: $scheduleType) {
                        Text("Daily").tag("daily")
                        Text("Weekdays").tag("weekdays")
                        Text("Custom").tag("custom")
                    }
                    
                    Picker("Preferred Time", selection: $preferredTime) {
                        Text("Morning").tag("morning")
                        Text("Evening").tag("evening")
                        Text("Anytime").tag("anytime")
                    }
                }
            }
            .navigationTitle("New Routine")
            .navigationBarTitleDisplayMode(.inline)
            .toolbar {
                ToolbarItem(placement: .cancellationAction) {
                    Button("Cancel") { dismiss() }
                }
                ToolbarItem(placement: .confirmationAction) {
                    Button("Save") {
                        saveRoutine()
                    }
                    .disabled(title.isEmpty)
                }
            }
        }
    }
    
    private func saveRoutine() {
        let routine = RoutineItem(
            title: title,
            notes: notes.isEmpty ? nil : notes,
            scheduleType: scheduleType,
            preferredTime: preferredTime
        )
        modelContext.insert(routine)
        try? modelContext.save()
        dismiss()
    }
}
