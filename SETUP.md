# Xcode Project Setup Guide

Since this repository contains source files, you'll need to create an Xcode project and add these files. Follow these steps:

## Step 1: Create New Xcode Project

1. Open Xcode
2. File → New → Project
3. Select **iOS** → **App**
4. Click **Next**
5. Fill in:
   - **Product Name**: `ProductivityOS`
   - **Interface**: `SwiftUI`
   - **Language**: `Swift`
   - **Storage**: `SwiftData` (check this box)
   - **Include Tests**: Optional
6. Click **Next** and choose a location
7. Click **Create**

## Step 2: Delete Default Files

Delete the default `ContentView.swift` that Xcode created (we have our own).

## Step 3: Add Source Files

1. In Xcode, right-click on the `ProductivityOS` folder in the Project Navigator
2. Select **Add Files to "ProductivityOS"...**
3. Navigate to the `ProductivityOS` folder in this repository
4. Select all the folders:
   - `Models/`
   - `Views/`
   - `Services/`
   - `ProductivityOSApp.swift`
5. Make sure **"Copy items if needed"** is checked
6. Make sure **"Create groups"** is selected
7. Click **Add**

## Step 4: Update App Entry Point

1. Open `ProductivityOSApp.swift`
2. Make sure it matches the provided file (it should already be correct)

## Step 5: Configure Build Settings

1. Select the project in Project Navigator
2. Select the **ProductivityOS** target
3. Go to **General** tab
4. Set **Minimum Deployments** to **iOS 17.0**
5. Go to **Signing & Capabilities**
6. Configure your Team for code signing (required for device testing)

## Step 6: Build and Run

1. Select an iPhone simulator or device
2. Press ⌘R to build and run
3. The app should launch with all 5 tabs

## Project Structure in Xcode

Your Xcode project should look like:

```
ProductivityOS
├── ProductivityOSApp.swift
├── Models/
│   ├── TaskItem.swift
│   ├── ProjectItem.swift
│   └── RoutineItem.swift
├── Views/
│   ├── ContentView.swift
│   ├── TasksView.swift
│   ├── ProjectsView.swift
│   ├── DevelopmentView.swift
│   ├── GeneralView.swift
│   ├── RoutineView.swift
│   ├── AddTaskView.swift
│   └── EditTaskView.swift
└── Services/
    └── TaskService.swift
```

## Troubleshooting

- **Build errors**: Make sure all files are added to the target (check Target Membership in File Inspector)
- **SwiftData errors**: Ensure iOS 17.0+ is set as minimum deployment
- **Missing imports**: All necessary imports are included in the source files
