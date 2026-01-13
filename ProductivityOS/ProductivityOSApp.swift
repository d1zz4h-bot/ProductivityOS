import SwiftUI
import SwiftData

@main
struct ProductivityOSApp: App {
    var body: some Scene {
        WindowGroup {
            ContentView()
        }
        .modelContainer(for: [TaskItem.self, ProjectItem.self, RoutineItem.self])
    }
}
