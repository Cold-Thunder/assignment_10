import 'package:freezed_annotation/freezed_annotation.dart';

import '../domain/notice.dart';

part 'notice_board.freezed.dart';

/// One-shot event: a save failed and was rolled back. [noticeId] is null when
/// the failed save was "mark all read". A new instance is created each time,
/// so repeated failures are always delivered to the UI listener.
class SaveFailedEvent {
  SaveFailedEvent({this.noticeId});

  final String? noticeId;
}

@freezed
abstract class NoticeBoard with _$NoticeBoard {
  const NoticeBoard._();

  const factory NoticeBoard({
    required List<Notice> notices,

    /// Ids with a save in flight (double-tap guard).
    @Default(<String>{}) Set<String> saving,
    @Default(false) bool markingAll,
    SaveFailedEvent? failure,
  }) = _NoticeBoard;

  int get unreadCount => notices.where((n) => !n.isRead).length;

}
