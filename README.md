# Rick and Morty Location Explorer

## Architecture & Decisions

### Clean Architecture
The project follows Clean Architecture principles to ensure scalability, maintainability, and testability. It is divided into three main layers:
- **Domain Layer**: Contains entities, repository interfaces, and use cases. This layer is independent of any other layer.
- **Data Layer**: Contains repository implementations, data sources (remote and local), and models (DTOs).
- **Presentation Layer**: Contains the UI logic (BLoC), pages, and widgets.

### State Management: BLoC
I chose **BLoC (Business Logic Component)** for state management because:
- It provides a clear separation between UI and business logic.
- It makes state changes predictable and easy to track.
- It is highly testable.
- It handles complex states (loading, success, error) effectively.

### Dependency Injection: GetIt
Used for service discovery and managing singleton instances like Dio, Repositories, and Use Cases.

### Local Caching: Hive
Hive is used for local storage due to its performance and ease of use with Flutter.

### Error Handling
A global error handling mechanism is implemented, including a reusable dialog for network errors with retry support.

## Setup Instructions

1.  **Clone the repository.**
2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run build_runner** (to generate JSON serialization and Hive adapters):
    ```bash
    flutter pub run build_runner build --delete-conflicting-outputs
    ```
4.  **Run the app:**
    ```bash
    flutter run
    ```

## Desktop Support
The app is designed with a responsive layout to support Desktop (macOS/Windows) alongside mobile.
