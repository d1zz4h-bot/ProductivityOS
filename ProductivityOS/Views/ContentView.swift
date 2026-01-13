import SwiftUI

struct ContentView: View {
    var body: some View {
        TabView {
            TasksView()
                .tabItem {
                    Label("Tasks", systemImage: "checklist")
                }
            
            ProjectsView()
                .tabItem {
                    Label("Projects", systemImage: "folder")
                }
            
            DevelopmentView()
                .tabItem {
                    Label("Development", systemImage: "hammer")
                }
            
            GeneralView()
                .tabItem {
                    Label("General", systemImage: "note.text")
                }
            
            RoutineView()
                .tabItem {
                    Label("Routine", systemImage: "repeat")
                }
        }
    }
}
