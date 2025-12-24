# Stopwatch App

Welcome to the **Stopwatch App**!

This is a clean, simple, and easy-to-use mobile application designed to help you track time effortlessly. Whether you're timing a workout, a cooking session, or a study sprint, this app has you covered with a beautiful and intuitive interface.

## Download

You can download the released version of the app (APK) from the link below:

**[Download Here](https://github.com/mahmoud-maher-1/Simple-Stopwatch-Application/releases/download/Android/Stopwatch.Application.apk)**

## Features

- **Start**: Begin tracking time with a single tap.
- **Stop/Pause**: Pause the timer whenever you need a break.
- **Resume**: Pick up exactly where you left off.
- **Reset**: Clear the timer and start fresh instantly.
- **Precise Timing**: Displays minutes, seconds, and milliseconds for accuracy.

## Getting Started (For Everyone)

If you have the app installed on your phone:
1.  Tap the app icon to open it.
2.  Press the **Start** button (play icon) to begin the timer.
3.  Press **Stop** (pause icon) to pause.
4.  Press **Reset** (refresh icon) to set the timer back to zero.

---

# Technical Documentation

This section is for developers and technical users interested in the code structure, architecture, and libraries used in this project.

## Architecture

This project follows a **Feature-First** architecture to ensure scalability and maintainability.

### Directory Structure
The `lib` folder is organized by features rather than layers:

```
lib/
├── features/
│   └── stopwatch/          # The main feature module
│       ├── logic/          # Business logic (State Management)
│       │   ├── stopwatch_cubit.dart
│       │   └── stopwatch_state.dart
│       └── view/           # UI Layer
│           ├── widgets/    # Reusable components (Display, Controls)
│           ├── stopwatch_page.dart  # Entry point with Dependency Injection
│           └── stopwatch_view.dart  # Visual layout
└── main.dart               # App Entry Point
```

## State Management

We use **[flutter_bloc](https://pub.dev/packages/flutter_bloc)** for state management, specifically the `Cubit` pattern, to separate business logic from the UI.

-   **StopwatchCubit**: Manages the timer logic (`Timer.periodic`), handling `start`, `stop`, and `reset` events.
-   **StopwatchState**: An `Equatable` state class that holds current status (`initial`, `running`, `paused`) and the elapsed `duration`.

## Key Dependencies

-   **flutter_bloc**: State management.
-   **equatable**: Simplifies object comparison for state updates.
-   **gap**: For easy spacing in UI layouts.
-   **google_fonts**: For modern typography (`Roboto Mono`).

## Development Setup

1.  **Prerequisites**: Ensure you have [Flutter SDK](https://flutter.dev/docs/get-started/install) installed.
2.  **Clone the Repo**:
    ```bash
    git clone <repository-url>
    cd stopwatch_app
    ```
3.  **Install Dependencies**:
    ```bash
    flutter pub get
    ```
4.  **Run the App**:
    ```bash
    flutter run
    ```
5.  **Run Tests**:
    ```bash
    flutter test
    ```
