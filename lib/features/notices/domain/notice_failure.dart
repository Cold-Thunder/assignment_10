/// Domain-level failures. The UI never sees Dio errors or raw messages.
sealed class NoticeFailure implements Exception {
  const NoticeFailure();
}

class LoadFailure extends NoticeFailure {
  const LoadFailure();
}

class SaveFailure extends NoticeFailure {
  const SaveFailure();
}
