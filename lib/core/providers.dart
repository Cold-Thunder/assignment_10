import 'package:assignment/core/config/config.dart';
import 'package:dio/dio.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:shared_preferences/shared_preferences.dart';

import '../features/notices/data/mock_notices_adapter.dart';
import '../features/notices/data/notice_repository_impl.dart';
import '../features/notices/data/read_state_store.dart';
import '../features/notices/domain/notice_repository.dart';
import 'debug/debug_switch.dart';

part 'providers.g.dart';

/// Composition root. Presentation code imports this file (never `data/`).

@Riverpod(keepAlive: true)
SharedPreferences sharedPreferences(Ref ref) =>
    throw UnimplementedError('Override sharedPreferencesProvider in main().');

@Riverpod(keepAlive: true)
Dio noticesDio(Ref ref) {
  final debug = ref.read(debugSwitchProvider.notifier);
  final dio = Dio(BaseOptions(baseUrl: AppConfig.mockBaseUrl));
  dio.httpClientAdapter = MockNoticesAdapter(
    store: ReadStateStore(ref.watch(sharedPreferencesProvider)),
    hooks: MockHooks(
      takeLoadFailure: debug.takeLoadFailure,
      takeSaveFailure: debug.takeSaveFailure,
      serveEmpty: () => debug.isServingEmpty,
    ),
  );
  return dio;
}

@Riverpod(keepAlive: true)
NoticeRepository noticeRepository(Ref ref) =>
    NoticeRepositoryImpl(ref.watch(noticesDioProvider));
