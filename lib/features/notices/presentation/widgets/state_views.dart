import 'package:assignment/core/services/app_spacing.dart';
import 'package:easy_localization/easy_localization.dart';
import 'package:flutter/material.dart';


/// Icon in a soft circle + title + body (+ optional action).
class MessageView extends StatelessWidget {
  const MessageView({
    super.key,
    required this.icon,
    required this.title,
    required this.body,
    this.circleColor,
    this.iconColor,
    this.onAction,
  });

  final IconData icon;
  final String title;
  final String body;
  final Color? circleColor;
  final Color? iconColor;
  final VoidCallback? onAction;

  @override
  Widget build(BuildContext context) {
    final colors = Theme.of(context).colorScheme;
    final spacing = context.spacing;
    return Padding(
      padding: EdgeInsets.all(spacing.xl),
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          Container(
            width: 72,
            height: 72,
            decoration: BoxDecoration(
              color: circleColor ?? colors.primaryContainer,
              shape: BoxShape.circle,
            ),
            child: Icon(
              icon,
              size: 34,
              color: iconColor ?? colors.onPrimaryContainer,
            ),
          ),
          SizedBox(height: spacing.lg),
          Text(
            title,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.titleMedium?.copyWith(
              fontWeight: FontWeight.w800,
            ),
          ),
          SizedBox(height: spacing.sm),
          Text(
            body,
            textAlign: TextAlign.center,
            style: Theme.of(context).textTheme.bodyMedium?.copyWith(
              color: colors.onSurfaceVariant,
            ),
          ),
          if (onAction != null) ...[
            SizedBox(height: spacing.lg),
            FilledButton(onPressed: onAction, child: Text('retry'.tr())),
          ],
        ],
      ),
    );
  }
}

class EmptyView extends StatelessWidget {
  const EmptyView({super.key});

  @override
  Widget build(BuildContext context) => MessageView(
        icon: Icons.campaign_outlined,
        title: 'empty.title'.tr(),
        body: 'empty.body'.tr(),
      );
}

class CaughtUpView extends StatelessWidget {
  const CaughtUpView({super.key});

  @override
  Widget build(BuildContext context) => MessageView(
        icon: Icons.check_circle_outline,
        title: 'caught_up.title'.tr(),
        body: 'caught_up.body'.tr(),
      );
}

class NoMatchView extends StatelessWidget {
  const NoMatchView({super.key});

  @override
  Widget build(BuildContext context) => MessageView(
        icon: Icons.filter_list_off,
        title: 'no_match.title'.tr(),
        body: 'no_match.body'.tr(),
      );
}

class ErrorView extends StatelessWidget {
  const ErrorView({super.key, required this.onRetry});

  final VoidCallback onRetry;

  @override
  Widget build(BuildContext context) => Center(
        child: MessageView(
          icon: Icons.warning_amber_rounded,
          circleColor: Theme.of(context).colorScheme.error.withValues(alpha: 0.14),
          iconColor: Theme.of(context).colorScheme.error,
          title: 'error.title'.tr(),
          body: 'error.body'.tr(),
          onAction: onRetry,
        ),
      );
}

/// Skeleton rows that pulse while notices load.
class SkeletonList extends StatefulWidget {
  const SkeletonList({super.key});

  @override
  State<SkeletonList> createState() => _SkeletonListState();
}

class _SkeletonListState extends State<SkeletonList>
    with SingleTickerProviderStateMixin {
  late final AnimationController _controller = AnimationController(
    vsync: this,
    duration: const Duration(milliseconds: 900),
  )..repeat(reverse: true);

  late final Animation<double> _opacity =
      Tween<double>(begin: 0.45, end: 1).animate(
    CurvedAnimation(parent: _controller, curve: Curves.easeInOut),
  );

  @override
  void dispose() {
    _controller.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final spacing = context.spacing;
    final fill = Theme.of(context).colorScheme.onSurface.withValues(alpha: 0.08);

    Widget bar(double factor, double height) => FractionallySizedBox(
          widthFactor: factor,
          alignment: AlignmentDirectional.centerStart,
          child: Container(
            height: height,
            decoration: BoxDecoration(
              color: fill,
              borderRadius: BorderRadius.circular(6),
            ),
          ),
        );

    return Semantics(
      label: 'a11y.loading'.tr(),
      child: ExcludeSemantics(
        child: FadeTransition(
          opacity: _opacity,
          child: ListView.separated(
            physics: const NeverScrollableScrollPhysics(),
            padding: EdgeInsets.all(spacing.lg),
            itemCount: 5,
            separatorBuilder: (_, __) => SizedBox(height: spacing.lg),
            itemBuilder: (_, __) => Row(
              children: [
                Container(
                  width: 44,
                  height: 44,
                  decoration: BoxDecoration(
                    color: fill,
                    borderRadius: BorderRadius.circular(spacing.md),
                  ),
                ),
                SizedBox(width: spacing.md),
                Expanded(
                  child: Column(
                    children: [
                      bar(0.9, 14),
                      SizedBox(height: spacing.sm),
                      bar(0.4, 12),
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
