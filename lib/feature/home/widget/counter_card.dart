import 'package:akillisletme/product/cache/hive_v2/model/counter_model.dart';
import 'package:akillisletme/product/const/app_paddings.dart';
import 'package:akillisletme/product/utils/button_feedback.dart';
import 'package:akillisletme/product/utils/relative_time.dart';
import 'package:flutter/material.dart';

class CounterCard extends StatelessWidget {
  const CounterCard({
    required this.counter,
    required this.onTap,
    required this.onIncrement,
    required this.onDecrement,
    required this.onDelete,
    super.key,
  });

  final CounterModel counter;
  final VoidCallback onTap;
  final VoidCallback onIncrement;
  final VoidCallback onDecrement;
  final VoidCallback onDelete;

  @override
  Widget build(BuildContext context) {
    final cs = Theme.of(context).colorScheme;
    final tt = Theme.of(context).textTheme;
    final hasTarget = counter.targetValue != null;
    final progress = hasTarget
        ? (counter.currentValue / counter.targetValue!).clamp(0.0, 1.0)
        : 0.0;
    final percent = (progress * 100).round();

    return Dismissible(
      key: ValueKey('dismiss_${counter.id}'),
      direction: DismissDirection.endToStart,
      background: Container(
        alignment: Alignment.centerRight,
        margin: const EdgeInsets.only(bottom: AppPaddings.s),
        padding: const EdgeInsets.only(right: AppPaddings.xl),
        decoration: BoxDecoration(
          color: cs.error,
          borderRadius: BorderRadius.circular(16),
        ),
        child: Icon(Icons.delete_rounded, color: cs.onError),
      ),
      confirmDismiss: (_) async {
        onDelete();
        return false;
      },
      child: Container(
        margin: const EdgeInsets.only(bottom: AppPaddings.s),
        decoration: BoxDecoration(
          color: cs.surface,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: cs.outlineVariant),
        ),
        clipBehavior: Clip.antiAlias,
        child: Material(
          color: Colors.transparent,
          child: InkWell(
            onTap: onTap,
            onLongPress: onDelete,
            borderRadius: BorderRadius.circular(16),
            child: Stack(
              children: [
                // Subtle gradient overlay at top
                Positioned(
                  top: 0,
                  left: 0,
                  right: 0,
                  height: 48,
                  child: DecoratedBox(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          cs.primary.withValues(alpha: 0.08),
                          Colors.transparent,
                        ],
                      ),
                    ),
                  ),
                ),
                // Content
                Padding(
                  padding: const EdgeInsets.symmetric(
                    horizontal: AppPaddings.l,
                    vertical: AppPaddings.m,
                  ),
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      // Top row: name + value
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              counter.name,
                              style: tt.titleMedium?.copyWith(
                                fontWeight: FontWeight.w600,
                              ),
                              maxLines: 1,
                              overflow: TextOverflow.ellipsis,
                            ),
                          ),
                          const SizedBox(width: AppPaddings.s),
                          Text(
                            '${counter.currentValue}',
                            style: tt.headlineMedium?.copyWith(
                              fontWeight: FontWeight.bold,
                              color: cs.primary,
                            ),
                          ),
                        ],
                      ),
                      // Group pill badge
                      if (counter.groupName != null) ...[
                        const SizedBox(height: AppPaddings.xs),
                        Container(
                          padding: const EdgeInsets.symmetric(
                            horizontal: AppPaddings.s,
                            vertical: 2,
                          ),
                          decoration: BoxDecoration(
                            color: cs.primaryContainer,
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                Icons.label_rounded,
                                size: 12,
                                color: cs.onPrimaryContainer,
                              ),
                              const SizedBox(width: AppPaddings.xs),
                              Text(
                                counter.groupName!,
                                style: tt.bodySmall?.copyWith(
                                  color: cs.onPrimaryContainer,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ],
                      // Progress bar
                      if (hasTarget) ...[
                        const SizedBox(height: AppPaddings.s),
                        Row(
                          children: [
                            Expanded(
                              child: ClipRRect(
                                borderRadius: BorderRadius.circular(8),
                                child: LinearProgressIndicator(
                                  value: progress,
                                  backgroundColor:
                                      cs.onSurface.withValues(alpha: 0.08),
                                  color: cs.primary,
                                  minHeight: 6,
                                ),
                              ),
                            ),
                            const SizedBox(width: AppPaddings.s),
                            Text(
                              '%$percent',
                              style: tt.bodySmall?.copyWith(
                                fontWeight: FontWeight.w600,
                                color: cs.primary,
                              ),
                            ),
                          ],
                        ),
                      ],
                      // Bottom row: relative time + buttons
                      const SizedBox(height: AppPaddings.s),
                      Row(
                        children: [
                          Expanded(
                            child: Text(
                              relativeTime(counter.lastUpdatedAt, context),
                              style: tt.bodySmall?.copyWith(
                                color: cs.onSurface.withValues(alpha: 0.4),
                              ),
                            ),
                          ),
                          _CircleButton(
                            icon: Icons.remove,
                            onTap: onDecrement,
                          ),
                          const SizedBox(width: AppPaddings.m),
                          _CircleButton(
                            icon: Icons.add,
                            onTap: onIncrement,
                          ),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
          ),
        ),
      ),
    );
  }
}

class _CircleButton extends StatelessWidget {
  const _CircleButton({required this.icon, required this.onTap});

  final IconData icon;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Material(
      color: Theme.of(context).colorScheme.surfaceContainerHighest,
      shape: const CircleBorder(),
      child: InkWell(
        customBorder: const CircleBorder(),
        onTap: () {
          ButtonFeedback.trigger();
          onTap();
        },
        child: SizedBox(
          width: 36,
          height: 36,
          child: Icon(icon, size: 20),
        ),
      ),
    );
  }
}
