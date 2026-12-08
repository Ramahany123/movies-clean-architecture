# Clean Architecture - Flutter (Movies App)

## Project Overview

This is a Flutter application designed to fetch and display movies and series using [The Movie Database (TMDB) API](https://developer.themoviedb.org/docs/getting-started). The project strictly follows **Clean Architecture** principles to ensure separation of concerns, testability, and maintainability.

### Architecture Overview

The project is organized into features, with each feature containing three layers:

1.  **Domain Layer (Business Logic):**
    - **Entities:** Pure Dart classes representing the business models (e.g., `Movie`).
    - **Repository Interfaces:** Abstract classes defining the contract for data operations.
    - **Use Cases:** Individual classes for specific business actions (e.g., `GetNowPlayingMoviesUsecase`).
2.  **Data Layer (Infrastructure):**
    - **Models:** Classes that extend Entities and include JSON serialization (e.g., `MovieModel`).
    - **Data Sources:** Handle raw data fetching from the TMDB API using Dio.
    - **Repository Implementations:** Fulfill the Domain's repository contracts, coordinating between data sources and handling error mapping.
3.  **Presentation Layer (UI):**
    - _Status:_ Folders created but implementation is pending. Intended to use State Management (e.g., Cubit/Bloc) to bridge UI and Use Cases.

### Core Technologies

- **Networking:** [Dio](https://pub.dev/packages/dio) with custom interceptors for authentication (Bearer Token).
- **Dependency Injection:** [GetIt](https://pub.dev/packages/get_it) as a service locator.
- **State Management:** (TBD - Recommended: Bloc/Cubit).
- **Data Consistency:** [Equatable](https://pub.dev/packages/equatable) for value-based object comparison.
- **Functional Programming:** Uses a `Result<T, Failure>` pattern for explicit error handling.

---

## Building and Running

1.  **Prerequisites:** Flutter SDK installed and configured.
2.  **Install Dependencies:**
    ```bash
    flutter pub get
    ```
3.  **Run the App:**
    ```bash
    flutter run
    ```

---

## Development Conventions

### 1. Feature-First Structure

Always create a new folder under `lib/` for each feature (e.g., `movies`, `series`) with the following sub-structure:

```
feature_name/
├── data/
│   ├── data_source/
│   ├── models/
│   └── repository/
├── domain/
│   ├── entities/
│   ├── repository/
│   └── usecases/
└── presentation/
    ├── components/
    ├── controller/
    └── screens/
```

### 2. Dependency Injection

All new services, data sources, repositories, and use cases must be registered in `lib/core/utils/service_locator.dart`.

### 3. Error Handling

- Avoid `try-catch` in the presentation layer.
- Use the `Result` class from `lib/core/utils/result.dart` to return either `Success` or `ResultFailure`.
- Map exceptions to `Failure` objects (defined in `lib/core/networking/error/failures.dart`) within the Repository implementation.

### 4. Code Style

- Follow the official [Dart Style Guide](https://dart.dev/guides/language/analysis-options).
- Use `equatable` for all Entities and Failures to simplify testing and state comparisons.
