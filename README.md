# Entertainment

A Flutter app for browsing movies, searching by title, and exploring recommendations from The Movie Database (TMDB).

![Flutter 3.41.2](https://img.shields.io/badge/Flutter-3.41.2-02569B)
![Dart 3](https://img.shields.io/badge/Dart-3-0175C2)
![BLoC](https://img.shields.io/badge/BLoC-state%20management-24556B)

<!-- Add Android screenshots here in one row at equal widths. Suggested captions are Browse movies, Search results, and Movie details. -->

## Features

- **Browse movies** in a swipeable Now Playing carousel and horizontal Popular and Top Rated lists.
- **Search by title** using the keyboard or search button. Scroll to load more results, clear the query to start over, or retry a failed request. The screen distinguishes an empty result set from a network error.
- **Open a movie** from a catalog or search result to see its release year, rating, runtime, genres, synopsis, and a grid of recommended titles.

**In development.** The Popular and Top Rated “See More” controls are placeholders for expanded lists.

## Tech stack

| Category | Technology | Purpose |
| --- | --- | --- |
| App | Flutter 3.41.2, Dart | Renders the Material UI. FVM pins Flutter through [`.fvmrc`](.fvmrc). |
| State | `flutter_bloc` 9.1.1, `bloc_concurrency` 0.3.1 | Drives browse, detail, and search screens. The search BLoC uses a restartable event transformer for query submissions. |
| Networking | Dio 5.9.2, TMDB API v3 | Fetches catalogs, movie details, recommendations, and search results. |
| Dependency wiring | GetIt 9.2.1 | Registers shared services and use cases, plus a BLoC factory for each screen. |
| Navigation | GoRouter 17.2.1 | Declares the browse, detail, and search routes. |
| Artwork | `cached_network_image` 3.4.1 | Loads and caches remote backdrop images on mobile. |

Package versions are the resolutions in [`pubspec.lock`](pubspec.lock). [`pubspec.yaml`](pubspec.yaml) declares the dependency constraints, including Dart `^3.9.2`. The checked-in lockfile requires Dart `>=3.11.0 <4.0.0` and Flutter `>=3.38.4`.

## Architecture

The movie feature has three layers. Screens and BLoCs handle UI events and request states in **presentation**. **Domain** defines movie entities, use cases, and the `MoviesRepo` contract. **Data** implements that contract and parses TMDB JSON into models that extend the domain entities.

The [GetIt service locator](lib/core/utils/service_locator.dart) binds `MoviesRepo` to `MoviesRepoImpl`. When the [search screen](lib/movies/presentation/screens/search_movies_screen.dart) opens, its `BlocProvider` creates a `SearchMoviesBloc` with the search use case. The BLoC turns repository results into states that the screen renders.

```mermaid
flowchart LR
    Screen["SearchMoviesScreen"] --> Bloc["SearchMoviesBloc"]
    Bloc --> UseCase["SearchMoviesUsecase"]
    UseCase --> Contract["MoviesRepo"]
    Impl["MoviesRepoImpl"] -. implements .-> Contract
    Impl --> Source["MovieRemoteDataSourceImpl"]
    Source --> Service["ApiService / Dio"]
    Service --> TMDB["TMDB API"]
```

## Engineering highlights

1. **Independent catalog requests.** `MoviesBloc` tracks the status of Now Playing, Popular, and Top Rated separately. Each section can show its own loading, success, or error state while the other requests complete. The section widgets filter rebuilds by their request status. [BLoC](lib/movies/presentation/controller/bloc/movies_bloc.dart) · [Popular section](lib/movies/presentation/components/popular_component.dart)
2. **Typed failures at the repository boundary.** `MoviesRepoImpl` wraps requests in a shared handler that returns a sealed `Result`. It maps connection, timeout, and HTTP errors into `Failure` values so BLoCs can handle success and failure explicitly without interpreting Dio exceptions. [Repository](lib/movies/data/repository/movies_repo_impl.dart) · [Error mapping](lib/core/networking/api_error_handler.dart)
3. **Pagination that handles short lists.** The results list checks for fewer than 300 logical pixels of content below the viewport during scrolling, after the first layout, and when the list grows. This lets a short first page trigger another request even when there’s nothing to scroll. The BLoC guards against overlapping requests, stops at the last page, and filters duplicate movie IDs as it appends results. If a page fails, the list stays visible and the footer retries that page. [Results list](lib/movies/presentation/components/search_results_list.dart) · [Search state](lib/movies/presentation/controller/bloc/search_movies_state.dart) · [Search BLoC](lib/movies/presentation/controller/bloc/search_movies_bloc.dart)
4. **Stale search responses are ignored.** Submitting or clearing a search advances a generation counter. First-page and pagination handlers check that counter after awaiting a result, so an older response cannot overwrite the active query. The underlying HTTP request can still finish. [Search BLoC](lib/movies/presentation/controller/bloc/search_movies_bloc.dart)
5. **Missing movie data.** The detail model defaults missing `overview`, `releaseDate`, or `backdropPath` values to an empty string, and missing `runtime` or rating values to zero. Ratings accept both integer and decimal JSON numbers. Search results show a placeholder when a backdrop is missing or fails to load. [Detail model](lib/movies/data/models/movie_detail_model.dart) · [Search result](lib/movies/presentation/components/search_movie_item.dart)

## Project structure

```text
lib/
├── main.dart                 # App startup, theme, and router
├── core/
│   ├── config/               # Build-time settings and token validation
│   ├── networking/           # Dio service, endpoints, and error mapping
│   ├── routes/               # GoRouter definitions
│   ├── styles/               # Shared theme and typography
│   └── utils/                # Service locator and result types
└── movies/
    ├── data/
    │   ├── data_source/       # TMDB requests
    │   ├── models/            # JSON parsing
    │   └── repository/        # MoviesRepo implementation
    ├── domain/
    │   ├── entities/          # Domain data types
    │   ├── parameters/        # Search, movie details, and recommendation inputs
    │   ├── repository/        # MoviesRepo contract
    │   └── usecases/          # Browse, details, recommendations, and search
    └── presentation/
        ├── components/        # Movie lists and reusable views
        ├── controller/bloc/   # Events, state, and request orchestration
        └── screens/           # Browse, detail, and search routes
```

## Getting started

Use Git, [FVM](https://fvm.app/documentation/getting-started/installation), and an Android emulator or USB-connected Android device with the [Flutter Android toolchain](https://docs.flutter.dev/platform-integration/android/setup). Clone the repository (use a GitHub account with access if the repository is private).

```sh
git clone https://github.com/Ramahany123/movies-clean-architecture.git
cd movies-clean-architecture
fvm install 3.41.2
fvm flutter pub get
```

### Configure TMDB

Live data requires internet access and a [TMDB API Read Access Token](https://developer.themoviedb.org/docs/authentication-application). From the repository root, copy the [example configuration](config/example.json) using the command for your shell.

**PowerShell**

```powershell
Copy-Item config/example.json config/local.json
```

**macOS or Linux**

```sh
cp config/example.json config/local.json
```

Open `config/local.json` and replace the empty `TMDB_READ_TOKEN` value with your own token. Git ignores this file. Flutter embeds the token in the build, so keep builds containing your token private.

### Run the app

Start your emulator or connect your device, then run the app in debug mode.

```sh
fvm flutter devices
fvm flutter run --dart-define-from-file=config/local.json
```

Flutter reads the JSON file at build time. [AppConfig](lib/core/config/app_config.dart) reads the resulting value and trims whitespace. If the token is missing or blank, [startup](lib/main.dart) shows setup instructions before making any requests. Otherwise, the [Dio interceptor](lib/core/networking/api_interceptor.dart) sends the token in the `Authorization` header. After changing the token, stop the app and rerun the command above.

## Data attribution

Movie data and images are provided by [The Movie Database](https://www.themoviedb.org/). This product uses the TMDB API but is not endorsed or certified by TMDB.
