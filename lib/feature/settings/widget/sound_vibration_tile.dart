import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class SoundVibrationTile extends StatefulWidget {
  const SoundVibrationTile({super.key});

  @override
  State<SoundVibrationTile> createState() => _SoundVibrationTileState();
}

class _SoundVibrationTileState extends State<SoundVibrationTile> {
  late bool _soundEnabled;
  late bool _vibrationEnabled;

  @override
  void initState() {
    super.initState();
    _soundEnabled = locator.sharedCache.isSoundEnabled;
    _vibrationEnabled = locator.sharedCache.isVibrationEnabled;
  }

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        SwitchListTile(
          title: Text(LocaleKeys.settings_sound.tr()),
          secondary: const Icon(Icons.volume_up_rounded),
          value: _soundEnabled,
          onChanged: (val) {
            setState(() => _soundEnabled = val);
            locator.sharedCache.setSoundEnabled(value: val);
          },
        ),
        SwitchListTile(
          title: Text(LocaleKeys.settings_vibration.tr()),
          secondary: const Icon(Icons.vibration_rounded),
          value: _vibrationEnabled,
          onChanged: (val) {
            setState(() => _vibrationEnabled = val);
            locator.sharedCache.setVibrationEnabled(value: val);
          },
        ),
      ],
    );
  }
}
