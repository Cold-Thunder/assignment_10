

import 'package:assignment/core/providers.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../domain/notice.dart';
import 'notice_board.dart';

part 'notices_controller.g.dart';

@Riverpod(keepAlive: true)
class NoticesController extends _$NoticesController {
  @override
  Future<NoticeBoard> build() async {
    final notices =
        await ref.read(noticeRepositoryProvider).fetchNotices();

    return NoticeBoard(notices: notices);
  }

  Future<void> refresh() async {
    final current = state.asData?.value;

    if (current != null &&
        (current.saving.isNotEmpty || current.markingAll)) {
      return;
    }

    // Keep the current board visible while refreshing.
    final fresh =
        await ref.read(noticeRepositoryProvider).fetchNotices();

    state = AsyncData(
      (current ?? const NoticeBoard(notices: []))
          .copyWith(notices: fresh),
    );
  }

  Future<void> markRead(String id) async {
    final board = state.asData?.value;

    if (board == null ||
        board.markingAll ||
        board.saving.contains(id)) {
      return;
    }

    final target = board.notices.where((notice) => notice.id == id);

    if (target.isEmpty || target.first.isRead) return;

    // Optimistic update.
    _update(
      (board) => board.copyWith(
        notices: _withRead(board.notices, {id}, true),
        saving: {...board.saving, id},
        failure: null,
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markRead(id);

      _update(
        (board) => board.copyWith(
          saving: {...board.saving}..remove(id),
        ),
      );
    } catch (_) {
      // Roll back if saving fails.
      _update(
        (board) => board.copyWith(
          notices: _withRead(board.notices, {id}, false),
          saving: {...board.saving}..remove(id),
          failure: SaveFailedEvent(noticeId: id),
        ),
      );
    }
  }

  Future<void> markAllRead() async {
    final board = state.asData?.value;

    if (board == null ||
        board.markingAll ||
        board.saving.isNotEmpty ||
        board.unreadCount == 0) {
      return;
    }

    final ids = {
      for (final notice in board.notices)
        if (!notice.isRead) notice.id,
    };

    // Optimistically mark all unread notices as read.
    _update(
      (board) => board.copyWith(
        notices: _withRead(board.notices, ids, true),
        markingAll: true,
        failure: null,
      ),
    );

    try {
      await ref.read(noticeRepositoryProvider).markAllRead();

      _update(
        (board) => board.copyWith(markingAll: false),
      );
    } catch (_) {
      // Roll back all affected notices if saving fails.
      _update(
        (board) => board.copyWith(
          notices: _withRead(board.notices, ids, false),
          markingAll: false,
          failure: SaveFailedEvent(),
        ),
      );
    }
  }

  Future<void> retry(SaveFailedEvent event) {
    final id = event.noticeId;
    return id == null ? markAllRead() : markRead(id);
  }

  void _update(NoticeBoard Function(NoticeBoard board) change) {
    final board = state.asData?.value;
    if (board == null) return;

    state = AsyncData(change(board));
  }

  List<Notice> _withRead(
    List<Notice> notices,
    Set<String> ids,
    bool isRead,
  ) {
    return [
      for (final notice in notices)
        if (ids.contains(notice.id))
          notice.copyWith(isRead: isRead)
        else
          notice,
    ];
  }
}
