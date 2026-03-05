import 'package:akillisletme/feature/confetti/confetti.dart';
import 'package:akillisletme/feature/counter/counter_view.dart';
import 'package:akillisletme/feature/counter/state/counter_cubit.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:akillisletme/product/utils/app_messenger.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:wakelock_plus/wakelock_plus.dart';

abstract class CounterViewModel extends State<CounterView> {
  CounterModel? counterModel;
  late final ConfettiController confettiController;

  @override
  void initState() {
    super.initState();
    counterModel = locator.productCache.counterCache.get(widget.counterId);
    confettiController = ConfettiController(
      duration: const Duration(seconds: 3),
    );

    if (locator.sharedCache.isKeepScreenOn) {
      WakelockPlus.enable();
    }
  }

  @override
  void dispose() {
    confettiController.dispose();
    WakelockPlus.disable();
    super.dispose();
  }

  void onTargetReached(BuildContext context) {
    if (locator.sharedCache.isVibrationEnabled) {
      HapticFeedback.heavyImpact();
    }
    confettiController.play();
    context.showSuccessSnack(LocaleKeys.counter_targetReached.tr());
  }

  Future<void> confirmReset(BuildContext context) async {
    final confirmed = await context.showConfirmDialog(
      title: LocaleKeys.counter_resetConfirmTitle.tr(),
      message: LocaleKeys.counter_resetConfirmMessage.tr(),
      isDestructive: true,
    );
    if (confirmed && context.mounted) {
      context.read<CounterCubit>().reset();
    }
  }
}
