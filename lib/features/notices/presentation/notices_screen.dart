import 'package:assignment/core/services/app_spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/foundation.dart';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../domain/notice.dart';
import 'format.dart';
import 'notice_board.dart';
import 'notice_filters.dart';
import 'notices_controller.dart';
import 'widgets/debug_sheet.dart';
import 'widgets/notice_card.dart';
import 'widgets/state_views.dart';

class NoticesScreen extends ConsumerWidget {
  const NoticesScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // A failed save was rolled back: say so kindly and offer Retry.
    ref.listen<SaveFailedEvent?>(
      noticesControllerProvider.select((value) => value.asData?.value.failure),
      (previous, event) {
        if (event == null) return;
        final messenger = ScaffoldMessenger.of(context);
        messenger.clearSnackBars();
        messenger.showSnackBar(
          SnackBar(
            content: Text(
              event.noticeId == null
                  ? 'save_failed_all'.tr()
                  : 'save_failed'.tr(),
            ),
            action: SnackBarAction(
              label: 'retry'.tr(),
              onPressed: () =>
                  ref.read(noticesControllerProvider.notifier).retry(event),
            ),
          ),
        );
      },
    );

    final notices = ref.watch(noticesControllerProvider);

    return Scaffold(
      body: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _Header(board: notices.asData?.value),
            Expanded(
              child: notices.when(
                loading: () => const SkeletonList(),

                error: (error, stackTrace) {
                  debugPrint('❌ Notice loading error: $error');

                  return ErrorView(
                    onRetry: () {
                      debugPrint('🔄 Retry button clicked');

                      ref.invalidate(noticesControllerProvider);
                    },
                  );
                },

                data: (board) => board.notices.isEmpty
                    ? _PullToRefresh(child: const EmptyView())
                    : const _NoticesBody(),
              ),
            ),
          ],
        ),
      ),
    );
  }
}

class _Header extends ConsumerWidget {
  const _Header({required this.board});

  final NoticeBoard? board;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final board = this.board;
    final canMarkAll =
        board != null && board.unreadCount > 0 && !board.markingAll;
    final isEnglish = context.locale.languageCode == 'en';

    return Padding(
      padding: EdgeInsets.fromLTRB(spacing.lg, spacing.md, spacing.sm, 0),
      child: Row(
        children: [
          Flexible(
            child: Text(
              'app_title'.tr(),
              overflow: TextOverflow.ellipsis,
              style: Theme.of(context).textTheme.headlineSmall
                  ?.copyWith(fontWeight: FontWeight.w800),
            ),
          ),
          if (board != null) ...[
            SizedBox(width: spacing.sm),
            _CountBadge(count: board.unreadCount),
          ],
          const Spacer(),
          if (kDebugMode)
            IconButton(
              icon: const Icon(Icons.bug_report_outlined),
              tooltip: 'debug.title'.tr(),
              onPressed: () => showModalBottomSheet<void>(
                context: context,
                builder: (_) => const DebugSheet(),
              ),
            ),
          IconButton(
            icon: const Icon(Icons.translate),
            tooltip: 'language_switch'.tr(),
            onPressed: () => context.setLocale(Locale(isEnglish ? 'bn' : 'en')),
          ),
          if (board != null)
            TextButton(
              onPressed: canMarkAll
                  ? () => ref
                        .read(noticesControllerProvider.notifier)
                        .markAllRead()
                  : null,
              child: Text('mark_all_read'.tr()),
            ),
        ],
      ),
    );
  }
}

/// Unread count. The number changes with a short animation so the countdown
/// is noticeable.
class _CountBadge extends StatelessWidget {
  const _CountBadge({required this.count});

  final int count;

  @override
  Widget build(BuildContext context) {
    if (count == 0) return const SizedBox.shrink();
    final colors = Theme.of(context).colorScheme;
    final label = localizedNumber(context, count);
    return Semantics(
      label: 'a11y.unread_count'.tr(args: [label]),
      excludeSemantics: true,
      child: Container(
        constraints: const BoxConstraints(minWidth: 24),
        padding: EdgeInsets.symmetric(
          horizontal: context.spacing.sm,
          vertical: 2,
        ),
        decoration: BoxDecoration(
          color: colors.primary,
          borderRadius: BorderRadius.circular(999),
        ),
        child: AnimatedSwitcher(
          duration: const Duration(milliseconds: 200),
          child: Text(
            label,
            key: ValueKey(count),
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.labelMedium?.copyWith(
              color: colors.onPrimary,
              fontWeight: FontWeight.w800,
            ),
          ),
        ),
      ),
    );
  }
}

class _NoticesBody extends ConsumerWidget {
  const _NoticesBody();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final visible = ref.watch(visibleNoticesProvider);
    final expandedId = ref.watch(expandedNoticeProvider);
    final unreadOnly = ref.watch(unreadOnlyProvider);
    final languageCode = context.locale.languageCode;
    final spacing = context.spacing;

    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const _FilterBar(),
        Expanded(
          child: visible.isEmpty
              ? _PullToRefresh(
                  child: unreadOnly
                      ? const CaughtUpView()
                      : const NoMatchView(),
                )
              : RefreshIndicator(
                  onRefresh: () => _refresh(context, ref),
                  child: ListView.separated(
                    physics: const AlwaysScrollableScrollPhysics(),
                    padding: EdgeInsets.fromLTRB(
                      spacing.lg,
                      spacing.xs,
                      spacing.lg,
                      spacing.xl,
                    ),
                    itemCount: visible.length,
                    separatorBuilder: (_, __) => SizedBox(height: spacing.md),
                    itemBuilder: (context, index) {
                      final notice = visible[index];
                      return NoticeCard(
                        key: ValueKey(notice.id),
                        notice: notice,
                        languageCode: languageCode,
                        timeLabel: formatNoticeTime(
                          context,
                          notice.publishedAt,
                        ),
                        expanded: notice.id == expandedId,
                        onTap: () => _open(ref, notice),
                        onAttachmentTap: () =>
                            _showMessage(context, 'attachment_mock'.tr()),
                      );
                    },
                  ),
                ),
        ),
      ],
    );
  }

  /// Open in place and mark read straight away (optimistic, with rollback).
  void _open(WidgetRef ref, Notice notice) {
    ref.read(expandedNoticeProvider.notifier).toggle(notice.id);
    ref.read(noticesControllerProvider.notifier).markRead(notice.id);
  }
}

class _FilterBar extends ConsumerWidget {
  const _FilterBar();

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final spacing = context.spacing;
    final unreadOnly = ref.watch(unreadOnlyProvider);
    final category = ref.watch(categoryFilterProvider);
    final unreadCount =
        ref.watch(noticesControllerProvider).asData?.value.unreadCount ?? 0;
    final allSelected = !unreadOnly && category == null;

    final unreadLabel = unreadCount == 0
        ? 'filter.unread'.tr()
        : '${'filter.unread'.tr()} ${localizedNumber(context, unreadCount)}';

    return Padding(
      padding: EdgeInsets.fromLTRB(
        spacing.lg,
        spacing.md,
        spacing.lg,
        spacing.md,
      ),
      child: Wrap(
        spacing: spacing.sm,
        runSpacing: spacing.sm,
        children: [
          FilterChip(
            label: Text('filter.all'.tr()),
            selected: allSelected,
            onSelected: (_) {
              ref.read(unreadOnlyProvider.notifier).setValue(false);
              ref.read(categoryFilterProvider.notifier).clear();
            },
          ),
          FilterChip(
            label: Text(unreadLabel),
            selected: unreadOnly,
            onSelected: (_) => ref.read(unreadOnlyProvider.notifier).toggle(),
          ),
          for (final c in NoticeCategory.values)
            FilterChip(
              label: Text('category.${c.name}'.tr()),
              selected: category == c,
              onSelected: (_) =>
                  ref.read(categoryFilterProvider.notifier).toggle(c),
            ),
        ],
      ),
    );
  }
}

/// Keeps pull-to-refresh working on screens that show a message, not a list.
class _PullToRefresh extends ConsumerWidget {
  const _PullToRefresh({required this.child});

  final Widget child;

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    return RefreshIndicator(
      onRefresh: () => _refresh(context, ref),
      child: LayoutBuilder(
        builder: (context, constraints) => SingleChildScrollView(
          physics: const AlwaysScrollableScrollPhysics(),
          child: ConstrainedBox(
            constraints: BoxConstraints(minHeight: constraints.maxHeight),
            child: Center(child: child),
          ),
        ),
      ),
    );
  }
}

Future<void> _refresh(BuildContext context, WidgetRef ref) async {
  try {
    await ref.read(noticesControllerProvider.notifier).refresh();
  } on Object {
    if (context.mounted) _showMessage(context, 'refresh_failed'.tr());
  }
}

void _showMessage(BuildContext context, String message) {
  final messenger = ScaffoldMessenger.of(context);
  messenger.clearSnackBars();
  messenger.showSnackBar(SnackBar(content: Text(message)));
}
