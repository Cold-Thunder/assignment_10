abstract final class AppConfig {
  static const mockBaseUrl = 'https://mock.notice101.app';
  static const noticesAsset = 'assets/data/notices.json';

  /// GET /notices answers after this long so the skeleton is visible (brief: 5 s).
  static const mockLoadDelay = Duration(seconds: 5);

  /// POST answers after this long so optimistic UI and rollback are visible.
  static const mockSaveDelay = Duration(milliseconds: 600);
}