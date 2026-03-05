# Home Module

## Özet
Ana ekran. Kullanıcının oluşturduğu tüm sayaçları listeler, filtreleme ve sıralama imkanı sunar.

## Yapılar
- **HomeCubit** (global): Sayaç CRUD, grup filtreleme, sıralama. `state_initialize.dart`'ta kayıtlı.
- **HomeState**: counters, selectedGroup, isLoading
- **HomeView**: StatelessWidget — BlocBuilder ile sayaç listesi render eder

## Widget'lar
- **CounterCard**: Sayaç kartı — renk şeridi, isim, değer, +/− butonları, swipe-to-delete, long-press silme
- **GroupFilterBar**: Yatay kaydırılabilir FilterChip listesi ("Tümü" + dinamik gruplar)
- **EmptyState**: Sayaç yokken gösterilen boş ekran (ikon + mesaj)
- **AddCounterSheet**: Hızlı sayaç ekleme bottom sheet (isim + renk seçimi)

## Navigasyon
- Kart tap → CounterRoute (tam ekran sayma)
- FAB (+) → AddCounterSheet
- AppBar settings ikonu → SettingsRoute
