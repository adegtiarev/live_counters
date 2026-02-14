# Live Counters

**Live Counters** is a modern, reactive Flutter application designed for tracking various metrics with ease. It features real-time updates, detailed statistics, and local data persistence, wrapped in a beautiful Material 3 interface.

## 📱 Screenshots

<div style="display: flex; flex-direction: row; gap: 10px;">
  <img src="Screen1.png" width="250" alt="Counters Screen" />
  <img src="Screen2.png" width="250" alt="Add Counter Dialog" />
  <img src="Screen3.png" width="250" alt="Statistics Screen" />
</div>

## ✨ Features

- **Create & Manage Counters:** Easily add new counters with custom names and auto-generated vibrant colors.
- **Real-time Updates:** Counters update instantly across the UI using reactive state management.
- **Detailed Statistics:** Visualize your progress with interactive bar charts filtered by:
    - Day
    - Week
    - Month
    - Year
- **Local Persistence:** All data is stored locally using SQLite, ensuring your counts are safe and available offline.
- **Material 3 Design:** A modern, adaptive UI that supports both Light and Dark modes.
- **Localization:** Fully localized in English and Russian.

## 🛠 Tech Stack & Architecture

This project follows a clean, maintainable architecture using the latest Flutter ecosystem tools.

- **Language:** Dart
- **Framework:** Flutter
- **State Management:** [Riverpod v3](https://riverpod.dev/) (using `riverpod_generator` for clean, boilerplate-free code).
- **Database:** [Drift](https://drift.simonbinder.eu/) (Reactive persistence library for SQLite).
- **Architecture:** MVVM / Repository Pattern.
    - **UI Layer:** Consumes providers to display data and dispatch events.
    - **Domain/Data Layer:** `CounterRepository` handles business logic and database interactions.
    - **Database Layer:** Drift tables (`LiveCounters`, `CounterEvents`) for structured data storage.
- **Localization:** Standard `flutter_localizations` with `.arb` files for type-safe internationalization.

## 📂 Project Structure

```
lib/
├── l10n/                  # Localization files (.arb)
├── src/
│   ├── database/          # Drift database schema and Repository implementation
│   ├── models/            # Data models
│   ├── providers/         # Riverpod providers (DI & State Management)
│   └── ui/                # UI Components
│       ├── widgets/       # Reusable widgets (e.g., CounterCard)
│       ├── counters_screen.dart  # Main screen with grid of counters
│       └── stats_screen.dart     # Statistics screen with custom charts
└── main.dart              # Entry point & App configuration
```

## 🚀 Getting Started

1.  **Clone the repository:**
    ```bash
    git clone https://github.com/adegtiarev/live_counters.git
    ```

2.  **Install dependencies:**
    ```bash
    flutter pub get
    ```

3.  **Run code generation (for Riverpod & Drift):**
    ```bash
    dart run build_runner build -d
    ```

4.  **Run the app:**
    ```bash
    flutter run
    ```
