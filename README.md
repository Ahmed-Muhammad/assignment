# iTunes Top 100 Albums - Mobile Application Assessment

A Flutter mobile application that displays the top 100 albums from the iTunes RSS API. This project was developed as a submission for a mobile app assessment, built with Clean Architecture, BLoC, and Dio.

---

## Assessment Overview

This project was built to fulfil the following assessment task:

**The Task:** Build a mobile application that lists the top 100 albums using the iTunes RSS feed API. The app should display a scrollable list of albums and allow users to view more details about each album. The goal is to demonstrate the ability to build a well-structured app following good practices.

**Time spent:** ~2-3 hours.

### Requirements Addressed
- [x] **API Usage:** Utilizes the iTunes Top Albums API (`https://itunes.apple.com/us/rss/topalbums/limit=100/json`) without requiring any authentication.
- [x] **Album List:** Displays a scrollable list of albums showing the **album name**, **album artwork**, and **artist name**.
- [x] **Detail Screen:** Tapping a list item opens a detail screen with extra information, including genre, release date, and external link capabilities.
- [x] **Tests:** Includes unit testing for core business logic (Use Cases, Repository etc.).
- [x] **Clear Instructions:** Step-by-step runner instructions are included below.

### Evaluation Criteria Covered
- **Code Organization and Readability:** The project follows strict Clean Architecture principles, ensuring distinct separation of concerns between domain, data, and presentation layers.
- **App Architecture:** Built on BLoC for deterministic state management and uses `get_it` and `injectable` for comprehensive dependency injection.
- **Error Handling and User Feedback:** Failures are strongly typed via `dartz` (`Either<L, R>`), providing safe exception handling at all stages, combined with error UI states and retry mechanisms.
- **Reusability:** Common widgets, gap spacing, text styles, and network handlers are compartmentalized in the core library.
- **API Integration and Data Management:** Data fetching relies on robust Dio configurations with customized json decoding models to defensively handle unpredictable fields.
- **Completeness:** The application handles loading states (shimmer), empty states, error states, and normal states efficiently. 
- **Best Practices:** Abides by rigorous Flutter/Dart linting rules, avoids magic numbers, and gracefully deals with edge cases like missing images or missing URL previews.

---

## How to Run

### Prerequisites

- Flutter SDK `>=3.10.4 <4.0.0`
- Dart SDK matching above

### Steps

```bash
# 1. Install dependencies
flutter pub get

# 2. Generate Injectable DI code
dart run build_runner build --delete-conflicting-outputs

# 3. Run the app
flutter run
```

### Run Unit Tests

```bash
flutter test
```

---

## Architecture

This project follows **Clean Architecture** with three layers per feature:

```text
lib/
├── core/                     # Shared infrastructure
│   ├── bootstrap/            # App initialization
│   ├── components/           # Reusable widgets
│   ├── errors/               # Failure types + error handler
│   ├── injection/            # GetIt + Injectable DI
│   ├── network/              # Dio factory
│   ├── styles/               # Colors + text styles
│   └── utils/                # Logger
└── features/
    └── albums/
        ├── domain/           # Entities, repository contracts, use cases
        ├── data/             # Models, datasources, repository implementations
        └── presentation/     # BLoC (Event + State + Bloc), screens, widgets
```

### State Management

**BLoC** (flutter_bloc) with explicit Events and States is the state management choice.

| Event | Description |
|---|---|
| `FetchAlbumsEvent` | Initial fetch on screen open |
| `RefreshAlbumsEvent` | Pull-to-refresh |

| State | Description |
|---|---|
| `AlbumsInitial` | Before first load |
| `AlbumsLoading` | Fetching |
| `AlbumsLoaded` | Success — holds list |
| `AlbumsError` | Failure — holds message |

### API 

```
GET https://itunes.apple.com/us/rss/topalbums/limit=100/json
```

No authentication required.

---

## Additional Features & UI Polish

- 2-column album grid with shimmer skeleton loading.
- Pull-to-refresh functionality.
- Detail screen with collapsing hero artwork, genre, release date, artist info tiles.
- Error state with an interactive retry button.
- Staggered entry animation on list items mapping down.
- Hero + fade/slide transition to detail screen seamlessly.
- Responsive handling of external links (e.g. redirecting to the iTunes store or web).
- Supports system dark/light mode dynamically.

---

## Tech Stack

| Package | Purpose |
|---|---|
| `flutter_bloc` | BLoC state management |
| `go_router` | Declarative routing |
| `dartz` | `Either<Failure, T>` error handling |
| `equatable` | Value equality |
| `get_it` + `injectable` | Dependency injection |
| `dio` + `pretty_dio_logger` | HTTP client |
| `cached_network_image` | Image caching |
| `shimmer` | Skeleton loaders |
| `url_launcher` | External URL launching (iTunes link) |
| `gap` | UI consistent spacing |
| `logger` | App-wide logging |

