# Counter Module

## Özet
Tam ekran sayma arayüzü. Kullanıcı büyük dokunulabilir alana tıklayarak sayar. Haptic feedback, hedef takibi ve sıfırlama özellikleri içerir.

## Yapılar
- **CounterCubit** (local): increment, decrement, reset, hedef kontrolü. BlocProvider view içinde.
- **CounterState**: counter (CounterModel), targetReached
- **CounterView**: StatefulWidget + CounterViewModel
- **CounterViewModel**: Wakelock yönetimi, hedef kutlama, sıfırlama onayı

## Widget'lar
- **CountDisplay**: Büyük animasyonlu sayı gösterimi (AnimatedSwitcher + ScaleTransition)
- **CountButton**: Ekranın büyük kısmını kaplayan dokunulabilir alan
- **CounterControls**: Alt bar — Geri Al (−1) ve Sıfırla butonları
- **TargetProgress**: Hedefe kalan linear progress bar + yüzde

## Navigasyon
- AppBar edit ikonu → CounterSettingsRoute (düzenleme modu)
- Geri → Home (HomeCubit otomatik güncellenir)
