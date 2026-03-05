# CountX - Sayac / Tally Counter App

Flutter ile gelistirilmis tally counter (sayac) uygulamasi. Birden fazla sayac olusturma, gruplama, hedef belirleme, istatistik takibi ve gunluk ozet gibi ozellikler sunar.

- **Package:** `akillisletme`
- **Bundle ID:** `com.countx.akillisletme`
- **SDK:** Dart ^3.10.7

## Kurulum

```bash
# Bagimlikari yukle
flutter pub get

# Code-gen dosyalarini olustur
dart run build_runner build --delete-conflicting-outputs

# Locale key'lerini olustur
flutter pub run easy_localization:generate -O lib/product/init/language -f keys -o locale_keys.g.dart --source-dir assets/translations
```

## Proje Yapisi

```
lib/
├── main.dart
├── feature/
│   ├── confetti/                              # Confetti partikul animasyonu (hedef tamamlama)
│   │   ├── confetti.dart
│   │   ├── confetti_module.dart
│   │   ├── constants.dart
│   │   ├── helper.dart
│   │   ├── particle.dart
│   │   ├── particle_stats.dart
│   │   └── enums/
│   ├── counter/                               # Tam ekran sayac (sayma ekrani)
│   │   ├── counter_view.dart
│   │   ├── state/                             # CounterCubit + CounterState
│   │   └── widget/                            # count_button, count_display, counter_controls, target_progress
│   ├── counter_settings/                      # Sayac olusturma / duzenleme
│   │   ├── counter_settings_view.dart
│   │   └── widget/                            # group_selector, step_size_selector, target_input
│   ├── home/                                  # Ana sayfa — sayac listesi
│   │   ├── home_view.dart                     # StatelessWidget, 3 BlocSelector
│   │   ├── state/                             # HomeCubit + HomeState (global)
│   │   └── widget/                            # counter_card, daily_summary_card, group_filter_bar,
│   │                                          # add_counter_sheet, empty_state, home_background
│   ├── login_process/
│   │   ├── onboarding/                        # 3 adimli PageView onboarding
│   │   │   ├── onboarding_view.dart
│   │   │   ├── cubit/                         # OnboardingCubit
│   │   │   ├── steps/                         # step1/, step2/, step3/
│   │   │   └── widget/                        # onboarding_nav_button
│   │   └── splash/                            # Splash ekrani + uygulama kontrolu
│   │       ├── splash_view.dart
│   │       ├── state/                         # SplashCubit + Freezed state
│   │       └── widgets/                       # error, loading, update_required
│   ├── settings/                              # Ayarlar sayfasi
│   │   ├── settings_view.dart
│   │   ├── about/                             # Hakkinda + yasal linkler
│   │   │   ├── about_view.dart
│   │   │   └── widget/                        # about_link_tile, version_tile
│   │   └── widget/                            # theme_tile, language_tile, sound_vibration_tile,
│   │                                          # screen_wake_tile, background_animation_tile,
│   │                                          # contact_us_tile, rate_app_tile, about_tile,
│   │                                          # settings_section
│   └── statistics/                            # Istatistik — heatmap takvim
│       ├── statistics_view.dart
│       ├── state/                             # StatisticsCubit + StatisticsState
│       └── widget/                            # heat_map_calendar, heat_map_day_cell,
│                                              # heat_map_legend, statistics_header
└── product/                                   # Paylasilan altyapi katmani
    ├── cache/                                 # Cache sistemi (SharedCache + Hive)
    │   ├── hive_v2/                           # Hive modelleri + adapter'lar
    │   │   └── model/                         # counter_model, counter_history_model, history_action
    │   ├── shared_operation/                  # SharedPreferences wrapper
    │   └── product_cache.dart                 # counterCache, historyCache, appModelCache
    ├── const/                                 # Sabitler
    │   ├── app_paddings.dart                  # xs=4, s=8, m=12, l=16, xl=20, xxl=24, xxxl=32
    │   ├── app_string.dart
    │   ├── counter_colors.dart                # 10 renk paleti
    │   └── regex_types.dart
    ├── generated/                             # FlutterGen output (assets.gen.dart, fonts.gen.dart)
    ├── init/
    │   ├── app_builder.dart                   # Global background + overlay builder
    │   ├── application_init.dart              # Binding + locator init
    │   ├── state_initialize.dart              # MultiBlocProvider (ThemeCubit, HomeCubit)
    │   └── language/                          # EasyLocalization ayarlari + locale_keys.g.dart
    ├── navigation/
    │   ├── app_router.dart                    # GoRouter yapilandirmasi (type-safe)
    │   └── route_transitions.dart             # Gecis animasyonlari (slide, fade)
    ├── service/
    │   ├── service_locator.dart               # GetIt DI
    │   └── services/                          # permission_service, remote_config_service, url_launcher_service
    ├── theme/
    │   ├── base/                              # light_theme, dark_theme
    │   ├── parts/                             # chip_theme vb.
    │   ├── state/                             # ThemeCubit
    │   └── widget/                            # Tema secim widget'lari
    ├── utils/                                 # button_feedback, relative_time, app_messenger vb.
    └── widget/                                # app_primary_button
```

## Uygulama Akisi

```
Ilk acilis:  Splash → Onboarding (3 step) → Home
Sonraki:     Splash → Home (direkt)
```

- Onboarding tamamlaninca `SharedCache.isOnboardingCompleted` kaydedilir
- Router `initialLocation: /splash`, SplashCubit uygulamayi kontrol eder
- Home'dan Counter, CounterSettings, Statistics ve Settings sayfasina gecilir

## Rotalar

| Rota | Path | Parametre | Gecis |
|------|------|-----------|-------|
| SplashRoute | `/splash` | — | fade |
| HomeRoute | `/` | — | fade |
| CounterRoute | `/counter` | `$extra: String` (counterId) | slide right |
| CounterSettingsRoute | `/counter-settings` | `$extra: CounterModel?` | slide right |
| StatisticsRoute | `/statistics` | — | slide right |
| SettingsRoute | `/settings` | — | slide right |
| AboutRoute | `/settings/about` | — | slide right |
| OnboardingRoute | `/onboarding` | — | fade |

## Ozellikler

### 1. Sayac Yonetimi (Home)

Ana ekran sayac listesini gosterir. Kullanici:
- Yeni sayac olusturabilir (FAB → AddCounterSheet)
- Sayaclari gruba gore filtreleyebilir (GroupFilterBar)
- Surukleme ile siralama yapabilir (ReorderableListView)
- Hizli artirma/azaltma yapabilir (CounterCard uzerinden)
- Sayaca tiklayarak tam ekran sayma moduna gecebilir

**Gunluk Ozet (DailySummaryCard):** Bugunun toplam artirma sayisi, aktif sayac sayisi ve gunluk seri (streak).

**State:** `HomeCubit` (global) — `lib/feature/home/state/`
- CRUD islemleri (add, update, delete)
- Increment/decrement (inline state update, full reload yok)
- Grup filtreleme, siralama
- Gunluk ozet ve streak hesaplama
- 90 gunluk gecmis temizligi (`_pruneOldHistory`)

### 2. Tam Ekran Sayac (Counter)

Sayaca tiklandiginda acilan tam ekran sayma modu:
- Buyuk sayi gosterimi (CountDisplay)
- Genisleyen "Say" butonu (CountButton)
- Hedef ilerleme cubugu (TargetProgress) — hedef varsa
- Geri al (decrement) ve sifirla (reset) kontrolleri
- Hedefe ulasildiginda confetti animasyonu + haptic feedback
- Radyal gradient arka plan (sayacin rengine gore)

**State:** `CounterCubit` (local) — `lib/feature/counter/state/`

### 3. Sayac Ayarlari (CounterSettings)

Yeni sayac olusturma veya mevcut sayaci duzenleme:
- Ad (TextField)
- Grup secimi (GroupSelector — mevcut gruplar + yeni)
- Adim buyuklugu (StepSizeSelector)
- Hedef (opsiyonel, TargetInput)
- 10 renk secenegi

### 4. Istatistikler (Statistics)

Kullanim istatistikleri ekrani:
- Heatmap takvim (HeatMapCalendar) — gunluk aktivite yogunlugu
- Toplam artirma, mevcut seri, en uzun seri (StatisticsHeader)
- Sayac bazli filtreleme (ChoiceChip)

**State:** `StatisticsCubit` — gecmisi bir kez yukler, filtre degistiginde bellekten filtreler

### 5. Ayarlar (Settings)

| Bolum | Icerik |
|-------|--------|
| Gorunum | Tema (light/dark/system), Dil (TR/EN), Arka plan animasyonu |
| Ses ve Titresim | Ses + titresim toggle, Ekrani acik tut (wakelock) |
| Destek | Bize ulasin, Uygulamayi puanla |
| Hakkinda | Hakkinda sayfasi (yasal linkler + versiyon) |

### 6. Hakkinda (About)

Yasal linkler (gizlilik politikasi, kullanim kosullari, KVKK, kabul edilebilir kullanim, iade politikasi, telif hakki) + uygulama versiyonu.

### 7. Onboarding

3 adimli PageView tabanli onboarding:
- Alt navigasyon: sol ok + sayfa gostergesi + sag ok
- Son adimda vurgu butonu ile tamamlama
- `SharedCache.isOnboardingCompleted` ile ikinci acilista atlanir

### 8. Confetti

Hedef tamamlandiginda tetiklenen partikul animasyonu. Uygulamaya ozel implementasyon (`lib/feature/confetti/`), harici paket kullanilmiyor.

## Veri Modelleri

### CounterModel (Hive)

```dart
final class CounterModel {
  final String id;              // UUID
  final String name;
  final int currentValue;       // default: 0
  final int? targetValue;       // Opsiyonel hedef
  final int stepSize;           // default: 1
  final int colorIndex;         // 0-9 arasi renk paleti
  final String? groupName;      // Kategori/grup
  final DateTime createdAt;
  final DateTime lastUpdatedAt;
  final int sortOrder;          // Manuel siralama
}
```

### CounterHistoryModel (Hive)

```dart
final class CounterHistoryModel {
  final String id;
  final String counterId;
  final HistoryAction action;   // increment, decrement, reset
  final int value;
  final int previousValue;
  final int newValue;
  final DateTime timestamp;
}
```

**Retention:** 90 gun. Eski kayitlar `loadCounters()` sirasinda temizlenir.

### HomeState (Freezed)

```dart
const factory HomeState({
  @Default([]) List<CounterModel> counters,
  @Default([]) List<CounterModel> filteredCounters,
  @Default([]) List<String> availableGroups,
  @Default(null) String? selectedGroup,
  @Default(false) bool isLoading,
  @Default(0) int todayTotalIncrements,
  @Default(0) int todayActiveCounters,
  @Default(0) int currentStreak,
}) = _HomeState;
```

## Altyapi

### Cache Sistemi

| Veri Tipi | Sistem | Erisim |
|-----------|--------|--------|
| bool, int, String | SharedCache (SharedPreferences) | `locator.sharedCache` |
| CounterModel, CounterHistoryModel | ProductCache (Hive) | `locator.productCache` |

### SharedKeys

```
firstAppOpen, theme, themeVariant, currentVersion, onboardingCompleted,
backgroundAnimation, soundEnabled, vibrationEnabled, keepScreenOn
```

### State Yonetimi

flutter_bloc + Freezed. Global cubit'ler `state_initialize.dart`'ta kayitli:
- **ThemeCubit** — tema modu (light/dark/system)
- **HomeCubit** — sayac CRUD, filtreleme, gunluk ozet

Feature-local cubit'ler view'da `BlocProvider` ile olusturulur:
- **CounterCubit** — tam ekran sayma
- **StatisticsCubit** — istatistik hesaplama
- **OnboardingCubit** — sayfa navigasyonu
- **SplashCubit** — uygulama kontrolu

### Dependency Injection (GetIt)

**Singleton'lar:** SharedCache, ProductCache, UrlLauncherService, PermissionService, RemoteConfigService

**Erisim:** `locator.sharedCache`, `locator.productCache` vb.

### Navigasyon

Type-safe GoRouter + `go_router_builder` code-gen. Yeni rota: `TypedGoRoute` + `GoRouteData` ekle, `build_runner` calistir.

### Coklu Dil (i18n)

`easy_localization` ile TR + EN. Ceviri dosyalari: `assets/translations/tr.json`, `en.json`. Type-safe key'ler: `locale_keys.g.dart`. Kullanim: `LocaleKeys.home_title.tr()`

### Tema Sistemi

Material 3 tema sistemi. Dark/light/system destegi. Renk varyantlari mevcut.
- Yapilandirma: `lib/product/theme/`
- State: `ThemeCubit` — variant secimini SharedCache'e kaydeder

### Firebase (Opsiyonel — Devre Disi)

Firebase Remote Config entegrasyonu hazir ama tamamen yorum satiri. Aktif etmek icin:
1. `application_init.dart`'taki Firebase satirini uncomment et
2. `firebase_options.dart` olustur (`flutterfire configure`)
3. `service_locator.dart`'ta RemoteConfigService kaydini uncomment et

## Bagimliklar

**Mimari:** flutter_bloc, freezed_annotation, go_router, get_it, equatable
**Depolama:** hive_ce, shared_preferences, path_provider
**Dil:** easy_localization
**UI:** flutter_svg, lottie, shimmer, font_awesome_flutter, smooth_page_indicator
**Arac:** audioplayers, url_launcher, permission_handler, package_info_plus, uuid, wakelock_plus

## Font'lar

| Font | Kullanim |
|------|----------|
| Poppins | Display + Headline (buyuk basliklar) |
| Inter | Title + Label + Body (govde metni) |

## Asset'ler

```
assets/
├── translations/    # tr.json, en.json
├── image/           # PNG/JPG
├── svg/             # SVG
├── lottie/          # Lottie animasyonlari
├── songs/           # Ses dosyalari (artirma sesi vb.)
└── font/            # Poppins, Inter
```

FlutterGen ile type-safe erisim: `Assets.image.xxx.image()`, `Assets.svg.xxx.svg()`, `Assets.lottie.xxx.lottie()`

## Dokumantasyon

### `doc/new_feature/`

Yeni ozellik ekleme rehberi. Her konu icin ayri `.md` dosyasi:

| Dosya | Konu |
|-------|------|
| `README.md` | Genel checklist + yonlendirme |
| `folder_structure.md` | Klasor yapisi kurallari |
| `data_storage.md` | Cache/storage karar agaci |
| `model_rules.md` | Model olusturma kurallari |
| `state_management.md` | Cubit + Freezed kurallari |
| `view_rules.md` | View yapisi kurallari |
| `widget_and_theme.md` | Widget + tema kurallari |
| `service_rules.md` | Servis yerlestirme kurallari |
| `service_initialization.md` | Locator + init akisi |
| `route_and_strings.md` | Rota + string ekleme |
| `enums_and_constants.md` | Enum + sabit kurallari |
| `assets_and_flutter_gen.md` | FlutterGen ile asset ekleme |

### Inline rehberler

| Dosya | Konum | Konu |
|-------|-------|------|
| `CACHE_GUIDE.md` | `lib/product/cache/` | Cache sistemi kullanim rehberi |
| `THEME.md` | `lib/product/theme/` | Tema sistemi dokumantasyonu |
| `ONBOARDING.md` | `lib/feature/login_process/onboarding/` | Onboarding modulu dokumantasyonu |

## Lint

`very_good_analysis` kullanilir. Generated dosyalar (`*.g.dart`, `*.freezed.dart`) analiz disinda tutulur.

```bash
flutter analyze
```
