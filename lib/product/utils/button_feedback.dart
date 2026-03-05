import 'package:akillisletme/product/service/service_locator.dart';
import 'package:flutter/services.dart';

/// Buton tiklama geri bildirimi — sistem sesi + haptic.
class ButtonFeedback {
  ButtonFeedback._();

  static void trigger() {
    final cache = locator.sharedCache;
    if (cache.isSoundEnabled) {
      SystemSound.play(SystemSoundType.click);
    }
    if (cache.isVibrationEnabled) {
      HapticFeedback.lightImpact();
    }
  }
}
