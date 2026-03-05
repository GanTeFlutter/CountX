import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class ScreenWakeTile extends StatefulWidget {
  const ScreenWakeTile({super.key});

  @override
  State<ScreenWakeTile> createState() => _ScreenWakeTileState();
}

class _ScreenWakeTileState extends State<ScreenWakeTile> {
  late bool _keepScreenOn;

  @override
  void initState() {
    super.initState();
    _keepScreenOn = locator.sharedCache.isKeepScreenOn;
  }

  @override
  Widget build(BuildContext context) {
    return SwitchListTile(
      title: Text(LocaleKeys.settings_keepScreenOn.tr()),
      secondary: const Icon(Icons.phonelink_lock_rounded),
      value: _keepScreenOn,
      onChanged: (val) {
        setState(() => _keepScreenOn = val);
        locator.sharedCache.setKeepScreenOn(value: val);
      },
    );
  }
}
