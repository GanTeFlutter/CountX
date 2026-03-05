import 'package:flutter/widgets.dart';

/// Returns a human-readable relative time string for [dateTime].
///
/// Uses the current locale from [context] to decide language (TR / EN).
String relativeTime(DateTime dateTime, BuildContext context) {
  final locale = Localizations.localeOf(context);
  final isTurkish = locale.languageCode == 'tr';
  final now = DateTime.now();
  final diff = now.difference(dateTime);

  if (diff.inSeconds < 60) {
    return isTurkish ? 'Az önce' : 'Just now';
  }
  if (diff.inMinutes < 60) {
    final m = diff.inMinutes;
    return isTurkish ? '${m}dk önce' : '${m}m ago';
  }
  if (diff.inHours < 24) {
    final h = diff.inHours;
    return isTurkish ? '${h}s önce' : '${h}h ago';
  }
  if (diff.inDays == 1) {
    return isTurkish ? 'Dün' : 'Yesterday';
  }
  final d = diff.inDays;
  return isTurkish ? '$d gün önce' : '${d}d ago';
}
