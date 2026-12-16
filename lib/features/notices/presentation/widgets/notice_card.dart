import 'package:assignment/core/services/app_spacing.dart';
import 'package:flutter/material.dart';

import '../../domain/notice.dart';
import '../format.dart';

/// Unread is not colour alone: bold title + "New" label with a dot + a
/// stronger border. Read cards fade back and show a "done" tick.
class NoticeCard extends StatelessWidget {
  const NoticeCard({
    super.key,
    required this.notice,
    required this.languageCode,
    required this.timeLabel,
    required this.expanded,
    required this.onTap,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final String languageCode;
  final String timeLabel;
  final bool expanded;
  final VoidCallback onTap;
  final VoidCallback onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final text = Theme.of(context).textTheme;
    final spacing = context.spacing;
    final unread = !notice.isRead;
    final dimmed = !unread && !expanded;
    final categoryLabel = 'category.${notice.category.name}'.trim();

    return AnimatedOpacity(
      duration: const Duration(milliseconds: 200),
      opacity: dimmed ? 0.6 : 1,
      child: Semantics(
        button: true,
        expanded: expanded,
        child: Material(
          color: unread ? colors.surface : colors.surfaceContainerLow,
          clipBehavior: Clip.antiAlias,
          shape: RoundedRectangleBorder(
            borderRadius: BorderRadius.circular(spacing.radius),
            side: BorderSide(
              color: unread ? colors.primary : colors.outlineVariant,
              width: unread ? 1.5 : 1,
            ),
          ),
          child: InkWell(
            onTap: onTap,
            child: Padding(
              padding: EdgeInsets.all(spacing.md),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Row(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      _CategoryIcon(name: notice.category.name),
                      SizedBox(width: spacing.md),
                      Expanded(
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            Text(
                              notice.title(languageCode),
                              style: text.titleSmall?.copyWith(
                                fontWeight:
                                    unread ? FontWeight.w800 : FontWeight.w500,
                              ),
                            ),
                            SizedBox(height: spacing.xs),
                            Text(
                              '$timeLabel · $categoryLabel',
                              style: text.bodySmall?.copyWith(
                                color: colors.onSurfaceVariant,
                              ),
                            ),
                          ],
                        ),
                      ),
                      SizedBox(width: spacing.sm),
                      if (unread)
                        const _NewBadge()
                      else
                        Icon(
                          Icons.done_all,
                          size: 18,
                          color: colors.onSurfaceVariant,
                          semanticLabel: 'a11y.read'.trim(),
                        ),
                    ],
                  ),
                  AnimatedSize(
                    duration: const Duration(milliseconds: 220),
                    curve: Curves.easeOutCubic,
                    alignment: Alignment.topCenter,
                    child: expanded
                        ? _Body(
                            notice: notice,
                            languageCode: languageCode,
                            onAttachmentTap: onAttachmentTap,
                          )
                        : const SizedBox(width: double.infinity),
                  ),
                ],
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _Body extends StatelessWidget {
  const _Body({
    required this.notice,
    required this.languageCode,
    required this.onAttachmentTap,
  });

  final Notice notice;
  final String languageCode;
  final VoidCallback onAttachmentTap;

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final link = notice.link;
    return Padding(
      padding: EdgeInsets.only(top: spacing.md),
      child: SizedBox(
        width: double.infinity,
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              notice.body(languageCode),
              style: Theme.of(context).textTheme.bodyMedium?.copyWith(height: 1.45),
            ),
            if (link != null)
              Padding(
                padding: EdgeInsets.only(top: spacing.md),
                child: ActionChip(
                  avatar: const Icon(Icons.attach_file, size: 18),
                  label: Text(Uri.tryParse(link)?.host ?? link),
                  onPressed: onAttachmentTap,
                ),
              ),
          ],
        ),
      ),
    );
  }
}

class _CategoryIcon extends StatelessWidget {
  const _CategoryIcon({required this.name});

  final String name;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    return Container(
      width: 40,
      height: 40,
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(context.spacing.md),
      ),
      child: Icon(
        categoryIcon(name),
        size: 22,
        color: colors.onPrimaryContainer,
      ),
    );
  }
}

class _NewBadge extends StatelessWidget {
  const _NewBadge();

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Container(
      padding: EdgeInsets.symmetric(horizontal: spacing.sm, vertical: 3),
      decoration: BoxDecoration(
        color: colors.primaryContainer,
        borderRadius: BorderRadius.circular(999),
      ),
      child: Row(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 8,
            height: 8,
            decoration: BoxDecoration(
              color: colors.primary,
              shape: BoxShape.circle,
            ),
          ),
          SizedBox(width: spacing.xs),
          Text(
            'new'.trim(),
            style: Theme.of(context).textTheme.labelSmall?.copyWith(
              fontWeight: FontWeight.w800,
              color: colors.onPrimaryContainer,
            ),
          ),
        ],
      ),
    );
  }
}
