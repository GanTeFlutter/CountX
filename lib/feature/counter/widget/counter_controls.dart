import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/init/language/locale_keys.g.dart';
import 'package:akillisletme/product/utils/button_feedback.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';

class CounterControls extends StatelessWidget {
  const CounterControls({
    required this.onUndo,
    required this.onReset,
    super.key,
  });

  final VoidCallback onUndo;
  final VoidCallback onReset;

  @override
  Widget build(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: AppPaddings.xxl),
      child: Row(
        children: [
          Expanded(
            child: _PillButton(
              icon: Icons.undo_rounded,
              label: LocaleKeys.counter_undo.tr(),
              onTap: onUndo,
            ),
          ),
          const SizedBox(width: AppPaddings.m),
          Expanded(
            child: _PillButton(
              icon: Icons.refresh_rounded,
              label: LocaleKeys.counter_reset.tr(),
              onTap: onReset,
            ),
          ),
        ],
      ),
    );
  }
}

class _PillButton extends StatelessWidget {
  const _PillButton({
    required this.icon,
    required this.label,
    required this.onTap,
  });

  final IconData icon;
  final String label;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    return Material(
      color: cs.surfaceContainerHighest,
      borderRadius: BorderRadius.circular(16),
      child: InkWell(
        borderRadius: BorderRadius.circular(16),
        onTap: () {
          ButtonFeedback.trigger();
          onTap();
        },
        child: Padding(
          padding: const EdgeInsets.symmetric(
            horizontal: AppPaddings.l,
            vertical: AppPaddings.m,
          ),
          child: Row(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Icon(icon, size: 20, color: cs.onSurface),
              const SizedBox(width: AppPaddings.s),
              Text(
                label,
                style: Theme.of(context).textTheme.labelLarge?.copyWith(
                      color: cs.onSurface,
                    ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
