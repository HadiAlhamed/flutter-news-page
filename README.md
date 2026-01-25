
# News Aggregator - Flutter Technical Implementation

A production-ready news application built with the Flutter Framework, focusing on custom viewport rendering, reactive state management, and efficient network caching.

## 🛠 Tech Stack & Dependencies

* **State Management:** `Get` (GetX) for reactive state, dependency injection, and route management.
* **Networking:** `Dio` for asynchronous HTTP requests and interceptors.
* **Image Handling:** `cached_network_image` for disk caching and memory management.
* **Utilities:** `timeago` for timestamp parsing and `url_launcher` for external intent handling.

---

## 🏗 Architectural Pattern

The project follows a **Feature-First Clean Architecture** approach:

```text
lib/
├── core/
│   └── network/        # DioClient, Interceptors, and API Endpoints
├── routes/
│   ├── app_pages.dart  # Mapping of Routes to Pages/Bindings
│   └── app_routes.dart # String constants for route names
├── features/
│   └── news/
│       ├── bindings/   # Dependency Injection (NewsBinding)
│       ├── controllers/# Business Logic (NewsController) & Pagination logic
│       ├── models/     # Data Transfer Objects (NewsModel)
│       ├── pages/      # View Layer (Sliver-based layouts)
│       └── widgets/    # Custom SliverGridDelegate & UI Components

```

---

## 📐 Technical Deep Dive: Custom Viewport Rendering

The core of the application is a custom `SliverGridDelegate` that handles an asymmetric layout. Unlike standard grids, this implementation manages a **7-item cycle** across **4 rows**.

### 1. Geometry Calculation

The grid uses a repeating cycle where:

* **Row 0:** 1 Item (Full Width)
* **Row 1-3:** 2 Items (50% Width)
* **Total height per cycle:** 

### 2. Viewport Virtualization Fix

To prevent "white-screen" rendering issues during rapid scrolling, the `getMinChildIndexForScrollOffset` was overridden to map pixel offsets to specific indices in the 7-item cycle:

```dart
// Row mapping logic
int rowIndex = (scrollOffset / itemHeight).floor();
int cycleNumber = rowIndex ~/ 4;
int rowInCycle = rowIndex % 4;
// Index mapping
return (cycleNumber * 7) + (rowInCycle == 0 ? 0 : 1 + (rowInCycle - 1) * 2);

```

This ensures the `SliverMultiBoxAdaptorElement` correctly identifies which children are "in-view" even when row heights and item counts are non-uniform.

---

## 🚦 Features Implementation

### Pagination Logic

The `NewsController` implements a scroll-listening guard. It monitors the `ScrollController` position and triggers a fetch for the next page when the `pixels` reach 90% of `maxScrollExtent`, preventing redundant API calls via a `loading` flag.

### Shared Element Transitions

`Hero` widgets are used for spatial consistency. The `article.url` is utilized as the unique `tag` to map thumbnails from the `SliverGrid` to the `SliverAppBar` background in the `ArticlePage`.

### Sliver Coordination

The `ArticlePage` utilizes a `CustomScrollView` to coordinate between a `SliverAppBar` and a `SliverToBoxAdapter`. This allows the header to respond to scroll deltas from the body, enabling the "pinned" and "expanded" height transitions.

---

## 💻 Setup and Initialization

1. **Dependency Injection:** Initialize the `NewsBinding` within the `GetPage` declaration to ensure the `NewsController` is available in the memory heap before the view is built.
2. **Environment:** Ensure `sdk: ^3.9.2` is installed.
3. **Execution:** To run the app, you must provide your NewsAPI key using the --dart-define flag:
```bash
flutter pub get
flutter run --dart-define=NEWS_API_KEY=YOUR_KEY_HERE

```

