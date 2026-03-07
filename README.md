# CountX - Tally Counter App

A feature-rich Flutter tally counter application with group management, target goals, statistics, streak tracking, and full customization.

**Flutter SDK:** 3.10.7+

---

## Features

- **Unlimited Counters** — Create, edit, delete, and reorder counters with drag-and-drop
- **Group Management** — Organize counters by category and filter by group
- **Target Goals** — Set optional targets per counter with progress bar visualization
- **Custom Step Size** — Flexible increment amount (default: 1)
- **Full-Screen Counter** — Dedicated counting view with large tap area
- **Statistics & Heat Map** — 365-day activity heat map, daily summaries, streak tracking
- **Streak System** — Track consecutive active days for motivation
- **History Tracking** — Automatic 90-day rolling history (increment/decrement/reset)
- **Confetti Celebration** — Particle animation when target is reached
- **Sound & Vibration** — Optional haptic and audio feedback
- **Keep Screen On** — Wakelock support for hands-free counting
- **8 Theme Variants** — Purple, Blue, Green, Orange, Red, Black, Teal, Indigo (Material 3)
- **Dark/Light/System Mode** — Full theme mode support
- **Multi-Language** — Turkish (default) and English
- **Onboarding** — 3-step first-run introduction
- **Version Check** — Firebase Remote Config for forced updates

---

## Architecture

```
lib/
├── main.dart
├── feature/           # Feature-based modules
│   ├── home/          # Counter list, daily summary, group filter
│   ├── counter/       # Full-screen counting view
│   ├── counter_settings/  # Create/edit counter form
│   ├── statistics/    # Heat map, streaks, analytics
│   ├── settings/      # App preferences & about page
│   ├── login_process/ # Splash screen & onboarding
│   └── confetti/      # Target celebration animation
└── product/           # Shared infrastructure
    ├── cache/         # Hive CE + SharedPreferences
    ├── const/         # Paddings, colors, strings, regex
    ├── generated/     # FlutterGen assets & fonts
    ├── init/          # App init, state setup, localization
    ├── navigation/    # GoRouter (type-safe)
    ├── service/       # GetIt DI, URL launcher, permissions
    ├── theme/         # Theme system (variants, light/dark, parts)
    ├── utils/         # Messenger, feedback, relative time
    └── widget/        # Shared button widgets
```

### Patterns

| Concern | Solution |
|---------|----------|
| State Management | **Cubit** (flutter_bloc) with **Freezed** immutable states |
| Dependency Injection | **GetIt** service locator |
| Navigation | **GoRouter** with type-safe code generation (`go_router_builder`) |
| Persistent Storage | **Hive CE** (models) + **SharedPreferences** (settings) |
| Localization | **EasyLocalization** with generated keys (`locale_keys.g.dart`) |
| Theming | Material 3 seed-based, modular theme parts |
| Code Generation | `build_runner` for Freezed, JSON, Hive adapters, GoRouter, FlutterGen |

---

## State Management

### Global Cubits
- **HomeCubit** — Counter CRUD, filtering, reordering, daily summary, streak calculation
- **ThemeCubit** — Theme variant and mode persistence

### Local Cubits
- **CounterCubit** — Single counter increment/decrement/reset, target check
- **StatisticsCubit** — Analytics computation, heat map data, streak metrics
- **SplashCubit** — Version check flow
- **OnboardingCubit** — Step progression

---

## Data Models

### CounterModel (Hive)
| Field | Type | Description |
|-------|------|-------------|
| id | String | UUID |
| name | String | Counter name |
| currentValue | int | Current count (default: 0) |
| targetValue | int? | Optional goal |
| stepSize | int | Increment amount (default: 1) |
| colorIndex | int | 0-9 color palette index |
| groupName | String? | Group category |
| createdAt | DateTime | Creation timestamp |
| lastUpdatedAt | DateTime | Last modified |
| sortOrder | int | Drag-reorder position |

### CounterHistoryModel (Hive)
| Field | Type | Description |
|-------|------|-------------|
| id | String | UUID |
| counterId | String | Foreign key |
| action | HistoryAction | increment / decrement / reset |
| value | int | Delta value |
| previousValue | int | Before action |
| newValue | int | After action |
| timestamp | DateTime | When it happened |

---

## Routing

```
/splash → SplashView (version check)
  ├── /onboarding → OnboardingView (first run)
  └── / → HomeView (main)
       ├── /counter → CounterView (full-screen counting)
       ├── /counter-settings → CounterSettingsView (create/edit)
       ├── /statistics → StatisticsView (analytics)
       └── /settings → SettingsView
            └── /about → AboutView
```

---

## Cache Strategy

### Hive CE (NoSQL)
- **CounterModel** — Counter definitions
- **CounterHistoryModel** — Action history (auto-pruned > 90 days)
- **AppCacheModel** — App metadata

### SharedPreferences
| Key | Purpose |
|-----|---------|
| theme | ThemeMode (light/dark/system) |
| themeVariant | Selected color variant |
| backgroundAnimation | Animation toggle |
| soundEnabled | Sound effects |
| vibrationEnabled | Haptic feedback |
| keepScreenOn | Wakelock toggle |
| onboardingCompleted | First-run flag |
| firstAppOpen | Initial launch detection |
| currentVersion | Last known app version |

---

## Dependencies

### Core
| Package | Version | Purpose |
|---------|---------|---------|
| flutter_bloc | ^9.1.1 | State management (Cubit) |
| freezed_annotation | ^3.0.0 | Immutable state/model classes |
| equatable | ^2.0.5 | Value equality |
| get_it | ^8.0.3 | Dependency injection |
| go_router | ^17.1.0 | Type-safe routing |
| json_annotation | ^4.8.0 | JSON serialization |

### Storage
| Package | Version | Purpose |
|---------|---------|---------|
| hive_ce | ^2.11.3 | Local NoSQL database |
| shared_preferences | ^2.5.4 | Key-value preferences |
| path_provider | ^2.1.5 | App directory paths |

### UI
| Package | Version | Purpose |
|---------|---------|---------|
| flutter_svg | ^2.0.17 | SVG rendering |
| font_awesome_flutter | ^10.12.0 | Icon set |
| lottie | ^3.3.2 | Lottie animations |
| shimmer | ^3.0.0 | Loading shimmer effect |
| smooth_page_indicator | ^1.2.1 | Page indicators |
| vector_graphics | ^1.1.15 | Vector graphics |

### Utilities
| Package | Version | Purpose |
|---------|---------|---------|
| audioplayers | ^6.5.1 | Sound effects |
| easy_localization | ^3.0.1 | Multi-language (TR/EN) |
| package_info_plus | ^8.3.0 | App version info |
| url_launcher | ^6.3.1 | Open URLs/email/phone |
| uuid | ^4.5.1 | UUID generation |
| wakelock_plus | ^1.2.8 | Keep screen on |
| permission_handler | ^11.3.1 | System permissions |

### Firebase
| Package | Version | Purpose |
|---------|---------|---------|
| firebase_core | ^4.4.0 | Firebase init |
| firebase_remote_config | ^6.1.4 | Remote version check |

### Dev
| Package | Version | Purpose |
|---------|---------|---------|
| build_runner | ^2.4.15 | Code generation |
| flutter_gen_runner | ^5.10.0 | Asset/font generation |
| freezed | ^3.0.0 | Freezed codegen |
| go_router_builder | ^4.2.0 | Route codegen |
| hive_ce_generator | ^1.10.0 | Hive adapter codegen |
| json_serializable | ^6.6.1 | JSON codegen |
| very_good_analysis | ^7.0.0 | Lint rules |

---

## Code Generation

```bash
dart run build_runner build --delete-conflicting-outputs
```

Generates:
- `*.freezed.dart` — Immutable classes
- `*.g.dart` — JSON serialization & Hive adapters
- `app_router.g.dart` — Typed routes
- `locale_keys.g.dart` — Translation keys
- `assets.gen.dart` / `fonts.gen.dart` — Asset constants

---

## Getting Started

```bash
# Install dependencies
flutter pub get

# Run code generation
dart run build_runner build --delete-conflicting-outputs

# Run the app
flutter run
```

---

## Theme Variants

| Variant | Color |
|---------|-------|
| Purple | #7C4DFF |
| Blue | #2196F3 |
| Green | #4CAF50 |
| Orange | #FF9800 |
| Red | #E91E63 |
| Black | #212121 |
| Teal | #009688 |
| Indigo | #3F51B5 |

## Counter Colors (10)

| # | Color | Hex |
|---|-------|-----|
| 0 | Green | #4CAF50 |
| 1 | Blue | #2196F3 |
| 2 | Red | #F44336 |
| 3 | Orange | #FF9800 |
| 4 | Purple | #9C27B0 |
| 5 | Teal | #009688 |
| 6 | Pink | #E91E63 |
| 7 | Brown | #795548 |
| 8 | BlueGrey | #607D8B |
| 9 | Yellow | #FFEB3B |

---

## Localization

- **Turkish** (default): `assets/translations/tr.json`
- **English**: `assets/translations/en.json`

Usage:
```dart
LocaleKeys.home_title.tr()
```
