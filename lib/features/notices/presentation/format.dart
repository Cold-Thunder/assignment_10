import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';
import 'package:intl/intl.dart';

String localizedNumber(BuildContext context, int value) =>
    NumberFormat.decimalPattern(context.locale.toString()).format(value);

/// "2 h ago", "Yesterday", "Mon", "Dec 3" - in the current language.
String formatNoticeTime(
  BuildContext context,
  DateTime published, {
  DateTime? now,
}) {
  final current = now ?? DateTime.now();
  final diff = current.difference(published);
  final locale = context.locale;

  if (diff.inMinutes < 1) return 'time.just_now'.tr();
  if (diff.inMinutes < 60) {
    return 'time.minutes_ago'
        .tr(args: [localizedNumber(context, diff.inMinutes)]);
  }
  if (DateUtils.isSameDay(published, current)) {
    return 'time.hours_ago'.tr(args: [localizedNumber(context, diff.inHours)]);
  }
  if (DateUtils.isSameDay(
    published,
    current.subtract(const Duration(days: 1)),
  )) {
    return 'time.yesterday'.tr();
  }
  if (diff.inDays < 7) return DateFormat.E(locale.toString()).format(published);
  return DateFormat.MMMd(locale.toString()).format(published);
}

IconData categoryIcon(String name) => switch (name) {
      'exams' => Icons.campaign_outlined,
      'classes' => Icons.videocam_outlined,
      _ => Icons.description_outlined,
    };
