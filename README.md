# gp2xx

A new Flutter project.

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.

## Project structure
lib/
├── core/             # Shared logic, utilities, constants, dependency injection setup
├── data/             # The data layer
│   ├── datasources/  # (e.g., local_data_source.dart, remote_data_source.dart)
│   ├── models/       # Data models (often extend domain entities with JSON conversion logic)
│   └── repositories/ # The Single Source of Truth for data (e.g., auth_repository.dart)
├── domain/           # (Optional) Business logic and core data definitions
│   ├── entities/     # Domain models/entities (pure Dart classes)
│   └── usecases/     # Business logic interactors
├── presentation/     # UI layer (also called 'UI' or 'views')
│   ├── pages/        # Screens/pages of the app
│   ├── viewmodels/   # State management (BLoC, Riverpod, etc.) and UI logic
│   └── widgets/      # Reusable UI components
└── main.dart         # Entry point