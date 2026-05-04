# APOD App 🚀

A modern Flutter application designed to explore NASA's Astronomy Picture of the Day (APOD). This app provides a visually rich experience, allowing users to discover the wonders of the universe through NASA's curated daily images and information.

## ✨ Features

- **Daily Space Discovery:** View the latest Astronomy Picture of the Day.
- **Rich Content:** Read detailed explanations provided by professional astronomers.
- **Immersive Experience:** Full-screen image viewing for high-quality NASA photography.
- **Multilingual Support:** Localization support for English and Spanish.
- **Offline Ready:** Environment-based configuration and robust network layer.

## 🛠 Tech Stack

- **Core Framework:** [Flutter](https://flutter.dev)
- **State Management:** 
  - [Riverpod](https://riverpod.dev) (Global dependency injection and state)
  - [Bloc](https://pub.dev/packages/flutter_bloc) (Component-level business logic)
- **Navigation:** [GoRouter](https://pub.dev/packages/go_router) (Declarative routing)
- **Networking:** [Dio](https://pub.dev/packages/dio) (with a custom `DioRouter` abstraction)
- **Environment Management:** [flutter_dotenv](https://pub.dev/packages/flutter_dotenv)
- **Internationalization:** [intl](https://pub.dev/packages/intl) and Flutter L10n
- **UI Components:** [Shimmer](https://pub.dev/packages/shimmer) for loading states

## 🏗 Architecture

The project follows a **Component-based Clean Architecture**, ensuring scalability and maintainability. Each feature under `lib/components/` is typically divided into:

- **Data Layer:** Handles API calls (via Dio) and data models.
- **Domain Layer:** Contains business logic, entities, and repository interfaces.
- **Presentation Layer:** Includes Flutter widgets and BLoCs for state management.

## 📂 Project Structure

```text
lib/
├── common/             # Shared utilities and environment config
├── components/         # Feature-based components (e.g., home)
│   └── [feature]/
│       ├── data/
│       ├── domain/
│       └── presentation/
├── l10n/               # Localization files (ARB)
├── network/            # Networking infrastructure (Dio, models, definitions)
├── ui/                 # Shared UI code (Themes, Global Widgets, Router)
└── main.dart           # Application entry point
```

## 🚀 Getting Started

### Prerequisites

- Flutter SDK (Check `pubspec.yaml` for version requirements)
- A NASA API Key (Get one at [api.nasa.gov](https://api.nasa.gov/))

### Installation

1. **Clone the repository:**
   ```bash
   git clone <repository-url>
   cd apod-app
   ```

2. **Environment Setup:**
   Copy `.env.example` to `.env` and add your NASA API key:
   ```bash
   cp .env.example .env
   ```
   Edit `.env`:
   ```text
   NASA_API_KEY=your_api_key_here
   ```

3. **Install Dependencies:**
   ```bash
   flutter pub get
   ```

4. **Generate Localization (if needed):**
   ```bash
   flutter gen-l10n
   ```

## 💻 Development

### Key Commands

- **Run the App:** `flutter run`
- **Run Tests:** `flutter test`
- **Analyze Code:** `flutter analyze`
- **Generate Mocks:** `flutter pub run build_runner build`

### Conventions

- **State Management:** Use Riverpod for global providers and dependencies. Use Bloc for localized component logic.
- **Routing:** All routes are defined in `lib/ui/router/app_router.dart`.
- **Networking:** Use the `DioRouter` abstraction for API calls. Definitions are found in `lib/network/definition/`.
- **Testing:** Always include unit and widget tests for new features.

---
*Developed as a showcase of modern Flutter architecture and best practices.*
