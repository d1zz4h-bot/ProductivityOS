# ProductivityOS

A local-first productivity app for iPhone built with SwiftUI and SwiftData.

## Features

- **Tasks Tab**: View and manage active tasks with due dates, priorities, and project linking
- **Projects Tab**: Organize tasks into projects with history tracking
- **Development Tab**: Placeholder for future development features
- **General Tab**: Manage general category tasks
- **Routine Tab**: Create and manage daily routines

## Requirements

- iOS 17.0+
- Xcode 15.0+
- Swift 5.9+

## Setup

1. Open the project in Xcode:
   ```
   open ProductivityOS.xcodeproj
   ```
   Or if using a package structure, create a new Xcode project and add the files.

2. Select your target device or simulator (iPhone only)

3. Build and run (⌘R)

## Project Structure

```
ProductivityOS/
├── ProductivityOSApp.swift      # App entry point
├── Models/
│   ├── TaskItem.swift           # Task data model
│   ├── ProjectItem.swift        # Project data model
│   └── RoutineItem.swift        # Routine data model
├── Views/
│   ├── ContentView.swift        # Main tab view
│   ├── TasksView.swift          # Tasks tab
│   ├── ProjectsView.swift       # Projects tab
│   ├── DevelopmentView.swift    # Development tab
│   ├── GeneralView.swift        # General tab
│   ├── RoutineView.swift        # Routine tab
│   ├── AddTaskView.swift        # Add/Edit task form
│   └── EditTaskView.swift       # Edit task form
└── Services/
    └── TaskService.swift        # Centralized task management
```

## Data Model

### TaskItem
- Active tasks appear in the Tasks tab
- Completed tasks disappear from Tasks but remain in Project history
- Supports due dates, priorities (0-3), duration, and project linking

### ProjectItem
- Contains multiple tasks
- Shows active and completed task history

### RoutineItem
- Minimal v0 implementation
- Supports schedule types (daily, weekdays, custom) and preferred times

## Usage

1. **Adding Tasks**: Tap the + button in Tasks or General tab
2. **Completing Tasks**: Swipe left on a task and tap "Complete"
3. **Projects**: Create projects in the Projects tab, then add tasks to them
4. **Routines**: Add routines in the Routine tab (v0 - basic functionality)

## Notes

- All data is stored locally on device using SwiftData
- No backend, no sync, no login required
- Data persists between app launches
