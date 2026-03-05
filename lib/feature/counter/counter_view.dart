import 'package:akillisletme/feature/confetti/confetti.dart';
import 'package:akillisletme/feature/confetti/enums/blast_directionality.dart';
import 'package:akillisletme/feature/counter/counter_view_model.dart';
import 'package:akillisletme/feature/counter/state/counter_cubit.dart';
import 'package:akillisletme/feature/counter/state/counter_state.dart';
import 'package:akillisletme/feature/counter/widget/count_button.dart';
import 'package:akillisletme/feature/counter/widget/count_display.dart';
import 'package:akillisletme/feature/counter/widget/counter_controls.dart';
import 'package:akillisletme/feature/counter/widget/target_progress.dart';
import 'package:akillisletme/feature/home/state/home_cubit.dart';
import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/navigation/app_router.dart';
import 'package:akillisletme/product/service/service_locator.dart';
import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

class CounterView extends StatefulWidget {
  const CounterView({required this.counterId, super.key});

  final String counterId;

  @override
  State<CounterView> createState() => _CounterViewState();
}

class _CounterViewState extends CounterViewModel {
  @override
  Widget build(BuildContext context) {
    if (counterModel == null) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }

    final cs = Theme.of(context).colorScheme;

    return BlocProvider(
      create: (_) => CounterCubit(
        counter: counterModel!,
        productCache: locator.productCache,
        sharedCache: locator.sharedCache,
      ),
      child: BlocListener<CounterCubit, CounterState>(
        listenWhen: (previous, current) =>
            !previous.targetReached && current.targetReached,
        listener: (context, state) {
          onTargetReached(context);
        },
        child: BlocListener<CounterCubit, CounterState>(
          listenWhen: (previous, current) =>
              previous.counter != current.counter,
          listener: (context, state) {
            context.read<HomeCubit>().loadCounters();
          },
          child: BlocSelector<CounterCubit, CounterState, CounterModel>(
          selector: (state) => state.counter,
          builder: (context, counter) {
            return Scaffold(
              appBar: AppBar(
                title: Text(
                  counter.name,
                  style: const TextStyle(fontWeight: FontWeight.bold),
                ),
                actions: [
                  IconButton(
                    icon: const Icon(Icons.edit_rounded),
                    onPressed: () async {
                      await CounterSettingsRoute(
                        $extra: counter,
                      ).push<void>(context);
                      if (context.mounted) {
                        final updated =
                            locator.productCache.counterCache.get(counter.id);
                        if (updated != null) {
                          context.read<CounterCubit>().updateModel(updated);
                        }
                      }
                    },
                  ),
                ],
              ),
              body: Stack(
                children: [
                  Positioned.fill(
                    child: DecoratedBox(
                      decoration: BoxDecoration(
                        gradient: RadialGradient(
                          center: const Alignment(0, -0.3),
                          radius: 1.2,
                          colors: [
                            cs.primary.withValues(alpha: 0.04),
                            Colors.transparent,
                          ],
                        ),
                      ),
                    ),
                  ),
                  SafeArea(
                    child: Column(
                      children: [
                        if (counter.targetValue != null)
                          Padding(
                            padding: const EdgeInsets.symmetric(
                              horizontal: AppPaddings.xxl,
                            ),
                            child: TargetProgress(
                              current: counter.currentValue,
                              target: counter.targetValue!,
                              color: cs.primary,
                            ),
                          ),
                        const SizedBox(height: AppPaddings.xl),
                        CountDisplay(
                          value: counter.currentValue,
                          color: cs.primary,
                        ),
                        const SizedBox(height: AppPaddings.l),
                        Expanded(
                          child: CountButton(
                            color: cs.primary,
                            onTap: () =>
                                context.read<CounterCubit>().increment(),
                          ),
                        ),
                        CounterControls(
                          onUndo: () =>
                              context.read<CounterCubit>().decrement(),
                          onReset: () => confirmReset(context),
                        ),
                        const SizedBox(height: AppPaddings.l),
                      ],
                    ),
                  ),
                  Align(
                    alignment: Alignment.topCenter,
                    child: ConfettiWidget(
                      confettiController: confettiController,
                      blastDirectionality: BlastDirectionality.explosive,
                      gravity: 0.15,
                      numberOfParticles: 25,
                      emissionFrequency: 0.05,
                      maxBlastForce: 30,
                      minBlastForce: 10,
                      colors: const [
                        Colors.red,
                        Colors.orange,
                        Colors.yellow,
                        Colors.green,
                        Colors.blue,
                        Colors.purple,
                        Colors.pink,
                      ],
                    ),
                  ),
                ],
              ),
            );
          },
        ),
        ),
      ),
    );
  }
}
