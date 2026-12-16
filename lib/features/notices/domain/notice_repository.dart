
import 'notice.dart';

abstract class NoticeRepository {
  /// Throws [LoadFailure] when the notices cannot be loaded.
  Future<List<Notice>> fetchNotices({bool unreadOnly = false});

  /// Throws [SaveFailure] when the read flag cannot be saved.
  Future<void> markRead(String id);

  /// Returns how many notices were updated. Throws [SaveFailure] on failure.
  Future<int> markAllRead();
}

