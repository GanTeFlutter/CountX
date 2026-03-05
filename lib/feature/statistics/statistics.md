# Statistics Module

## Özet
İstatistik ekranı. GitHub tarzı heat map takvim ile kullanıcı aktivitesini görselleştirir. Günlük, toplam ve seri istatistiklerini gösterir.

## Yapılar
- **StatisticsCubit** (local): History verilerini yükler, günlük gruplar, streak hesaplar. BlocProvider view içinde.
- **StatisticsState**: dailyCounts (Map<DateTime, int>), totalAllTime, currentStreak, longestStreak, selectedCounterId
- **StatisticsView**: StatelessWidget — BlocProvider ile local cubit oluşturur

## Widget'lar
- **HeatMapCalendar**: 13 haftalık (91 gün) custom heat map grid, yatay scroll, 7 satır (Pzt-Paz)
- **HeatMapDayCell**: Tek gün hücresi — 5 yoğunluk seviyesi (0, 1-5, 6-15, 16-30, 31+)
- **HeatMapLegend**: "Az ... Çok" renk skalası gösterimi
- **StatisticsHeader**: 3 sütunlu özet kartı — Toplam, Mevcut Seri, En Uzun Seri

## Veri Kaynağı
- **CounterHistoryModel**: Her increment/decrement/reset aksiyonu Hive'a kaydedilir
- StatisticsCubit tüm history'yi yükler ve günlük bazda gruplar

## Navigasyon
- HomeView AppBar bar_chart ikonu → StatisticsRoute
- DailySummaryCard tap → StatisticsRoute
- Geri → Home
