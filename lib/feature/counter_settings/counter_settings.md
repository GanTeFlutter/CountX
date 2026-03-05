# Counter Settings Module

## Özet
Sayaç oluşturma ve düzenleme ekranı. İsim, renk, grup, artış miktarı ve hedef ayarlarını içerir.

## Yapılar
- **CounterSettingsView**: StatefulWidget — form alanları ile sayaç yapılandırma
- Cubit kullanmaz, doğrudan HomeCubit üzerinden addCounter/updateCounter çağırır

## Widget'lar
- **ColorPickerRow**: 10 renkli daire seçici (Wrap layout, check icon ile seçim gösterimi)
- **StepSizeSelector**: SegmentedButton (+1, +5, +10, +33, Özel) + özel değer TextField
- **TargetInput**: Switch ile hedef açma/kapama + number TextField

## Modlar
- **Yeni sayaç**: `counter` parametresi null gelir, UUID ile yeni model oluşturur
- **Düzenleme**: `counter` parametresi dolu gelir, mevcut değerleri form'a yükler

## Navigasyon
- Kaydet → pop (Home veya Counter ekranına döner)
