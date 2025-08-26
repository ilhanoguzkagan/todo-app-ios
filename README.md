# TodoApp - iOS To-Do Application

A modern iOS to-do application built with SwiftUI, Firebase Authentication, RevenueCat integration, and Core Data for local storage.

## Features

- **Authentication**: Firebase Authentication with email/password
- **Local Storage**: Core Data for offline task management
- **Subscriptions**: RevenueCat integration for future premium features
- **Modern UI**: SwiftUI with iOS 15+ support
- **Architecture**: MVVM pattern for clean code separation

## Project Structure

```
TodoApp/
├── App/
│   ├── TodoAppApp.swift          # App entry point with Firebase & RevenueCat setup
│   └── ContentView.swift         # Root view with authentication state management
├── Views/
│   ├── AuthView.swift            # Login/Register interface
│   └── TaskListView.swift        # Main task management interface
├── ViewModels/
│   └── TaskViewModel.swift       # Task management business logic
├── Models/
│   ├── Task+CoreDataClass.swift     # Core Data Task entity
│   └── Task+CoreDataProperties.swift # Task properties and helpers
├── Services/
│   ├── AuthenticationManager.swift  # Firebase Auth wrapper
│   └── RevenueCatManager.swift     # RevenueCat subscription management
├── CoreData/
│   ├── TodoModel.xcdatamodeld      # Core Data model definition
│   └── PersistenceController.swift # Core Data stack management
└── GoogleService-Info.plist       # Firebase configuration (placeholder)
```

## Requirements

- iOS 15.0+
- Xcode 15.0+
- Swift 5.9+

## Dependencies

- **Firebase iOS SDK**: Authentication and Firestore
- **RevenueCat**: Subscription management
- **Core Data**: Local data persistence

## Setup Instructions

### 1. Firebase Setup

1. Create a new Firebase project at [Firebase Console](https://console.firebase.google.com)
2. Add an iOS app to your project with bundle ID: `com.todoapp.TodoApp`
3. Download the `GoogleService-Info.plist` file
4. Replace the placeholder `TodoApp/GoogleService-Info.plist` with your actual file
5. Enable Authentication > Email/Password in Firebase Console

### 2. RevenueCat Setup

1. Create account at [RevenueCat](https://app.revenuecat.com)
2. Create a new project and add an iOS app
3. Copy your public API key
4. Replace `"your_revenuecat_public_key_here"` in `TodoAppApp.swift` with your actual key

### 3. Build and Run

1. Open `TodoApp.xcodeproj` in Xcode
2. Select your target device or simulator
3. Build and run the project (⌘+R)

## Usage

### Authentication
- Users can sign up with email/password
- Login/logout functionality
- Password reset via email

### Task Management
- Create new tasks with title and description
- Mark tasks as complete/incomplete
- Delete tasks with swipe gesture
- View completion progress
- Tasks are automatically synced with user account

### Data Storage
- Tasks stored locally with Core Data
- User-specific task filtering
- Offline-first approach with future cloud sync capability

## Architecture

### MVVM Pattern
- **Views**: SwiftUI views for UI presentation
- **ViewModels**: Business logic and state management
- **Models**: Core Data entities and data structures

### Services
- **AuthenticationManager**: Handles Firebase Auth operations
- **RevenueCatManager**: Manages subscription state
- **PersistenceController**: Core Data stack management

## Future Features

- [ ] Cloud synchronization with Firestore
- [ ] Push notifications for task reminders
- [ ] Premium subscription features
- [ ] Task categories and tags
- [ ] Due dates and priority levels
- [ ] Apple Watch companion app

## Contributing

1. Fork the repository
2. Create a feature branch
3. Make your changes
4. Add tests if applicable
5. Submit a pull request

## License

This project is licensed under the MIT License.

## Support

For issues and questions, please create an issue in the repository or contact the development team.