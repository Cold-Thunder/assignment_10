import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/notice.dart';
import 'notices_controller.dart';

part 'notice_filters.g.dart';

@riverpod
class UnreadOnly extends _$UnreadOnly {
  @override
  bool build() => false;

  void toggle() => state = !state;
  void setValue(bool value) => state = value;
}

@riverpod
class CategoryFilter extends _$CategoryFilter {
  @override
  NoticeCategory? build() => null;

  void toggle(NoticeCategory category) =>
      state = state == category ? null : category;
  void clear() => state = null;
}

@riverpod
class ExpandedNotice extends _$ExpandedNotice {
  @override
  String? build() => null;

  void toggle(String id) => state = state == id ? null : id;
}

@riverpod
List<Notice> visibleNotices(Ref ref) {
  final board = ref.watch(noticesControllerProvider).asData?.value;
  if (board == null) return const [];
  final unreadOnly = ref.watch(unreadOnlyProvider);
  final category = ref.watch(categoryFilterProvider);
  final expandedId = ref.watch(expandedNoticeProvider);

  return board.notices.where((n) {
    if (category != null && n.category != category) return false;
    if (unreadOnly && n.isRead && n.id != expandedId) return false;
    return true;
  }).toList();
}
