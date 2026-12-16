import 'dart:convert';
import 'dart:typed_data';

import 'package:assignment/core/config/config.dart';
import 'package:dio/dio.dart';
import 'package:flutter/services.dart' show rootBundle;

import 'read_state_store.dart';

/// Hooks into the debug switch, so this class does not know about Riverpod.
class MockHooks {
  const MockHooks({
    required this.takeLoadFailure,
    required this.takeSaveFailure,
    required this.serveEmpty,
  });

  final bool Function() takeLoadFailure;
  final bool Function() takeSaveFailure;
  final bool Function() serveEmpty;
}

/// A fake server behind Dio.
///
///   GET  /notices[?filter=unread]  -> { server_time, notices: [...] }
///   POST /notices/{id}/read        -> { id, is_read: true }
///   POST /notices/read-all         -> { updated: <count> }
///
/// Read flags live in memory here and are mirrored to local storage, so the
/// next GET (or the next app launch) returns the new state.
class MockNoticesAdapter implements HttpClientAdapter {
  MockNoticesAdapter({
    required ReadStateStore store,
    required MockHooks hooks,
    Duration loadDelay = AppConfig.mockLoadDelay,
    Duration saveDelay = AppConfig.mockSaveDelay,
    DateTime Function()? clock,
  })  : _store = store,
        _hooks = hooks,
        _loadDelay = loadDelay,
        _saveDelay = saveDelay,
        _clock = clock ?? DateTime.now;

  static final _readPath = RegExp(r'^/notices/([^/]+)/read$');

  final ReadStateStore _store;
  final MockHooks _hooks;
  final Duration _loadDelay;
  final Duration _saveDelay;
  final DateTime Function() _clock;

  List<Map<String, dynamic>>? _seed;
  final Map<String, bool> _readFlags = {};

  Future<void> _ensureSeeded() async {
    if (_seed != null) return;
    final raw = await rootBundle.loadString(AppConfig.noticesAsset);
    final json = jsonDecode(raw) as Map<String, dynamic>;
    final seed = (json['notices'] as List).cast<Map<String, dynamic>>();
    final persisted = _store.load();
    for (final notice in seed) {
      final id = notice['id'] as String;
      _readFlags[id] = persisted[id] ?? (notice['is_read'] as bool);
    }
    _seed = seed;
  }

  @override
  Future<ResponseBody> fetch(
    RequestOptions options,
    Stream<Uint8List>? requestStream,
    Future<void>? cancelFuture,
  ) async {
    await _ensureSeeded();
    final path = options.uri.path;
    final method = options.method.toUpperCase();

    if (method == 'GET' && path == '/notices') return _list(options);
    if (method == 'POST') {
      if (path == '/notices/read-all') return _readAll();
      final match = _readPath.firstMatch(path);
      if (match != null) return _read(match.group(1)!);
    }
    return _json(404, {'error': 'not_found'});
  }

  Future<ResponseBody> _list(RequestOptions options) async {
    await Future<void>.delayed(_loadDelay);
    if (_hooks.takeLoadFailure()) {
      throw DioException(
        requestOptions: options,
        type: DioExceptionType.connectionError,
        message: 'Mock connection error',
      );
    }

    final now = _clock();
    final unreadOnly = options.uri.queryParameters['filter'] == 'unread';
    final items = <Map<String, dynamic>>[];
    if (!_hooks.serveEmpty()) {
      for (final notice in _seed!) {
        final view = _view(notice, now);
        if (unreadOnly && view['is_read'] == true) continue;
        items.add(view);
      }
      items.sort(
        (a, b) =>
            (b['published_at'] as String).compareTo(a['published_at'] as String),
      );
    }
    return _json(200, {
      'server_time': now.toUtc().toIso8601String(),
      'notices': items,
    });
  }

  Future<ResponseBody> _read(String id) async {
    await Future<void>.delayed(_saveDelay);
    if (_hooks.takeSaveFailure()) return _json(500, {'error': 'mock_failure'});
    if (!_readFlags.containsKey(id)) return _json(404, {'error': 'not_found'});
    _readFlags[id] = true;
    await _store.save(_readFlags);
    return _json(200, {'id': id, 'is_read': true});
  }

  Future<ResponseBody> _readAll() async {
    await Future<void>.delayed(_saveDelay);
    if (_hooks.takeSaveFailure()) return _json(500, {'error': 'mock_failure'});
    var updated = 0;
    for (final id in _readFlags.keys.toList()) {
      if (_readFlags[id] != true) updated++;
      _readFlags[id] = true;
    }
    await _store.save(_readFlags);
    return _json(200, {'updated': updated});
  }

  /// The starter data only has a time of day, so `days_ago` places it on a
  /// date. A time that would land in the future moves back one day.
  Map<String, dynamic> _view(Map<String, dynamic> notice, DateTime now) {
    final parts =
        (notice['published_at'] as String).split(':').map(int.parse).toList();
    final daysAgo = (notice['days_ago'] as int?) ?? 0;
    var at = DateTime(
      now.year,
      now.month,
      now.day - daysAgo,
      parts[0],
      parts[1],
      parts[2],
    );
    if (at.isAfter(now)) at = at.subtract(const Duration(days: 1));
    return {
      ...notice,
      'published_at': at.toUtc().toIso8601String(),
      'is_read': _readFlags[notice['id']] ?? false,
    };
  }

  ResponseBody _json(int status, Map<String, dynamic> body) {
    return ResponseBody.fromString(
      jsonEncode(body),
      status,
      headers: {
        Headers.contentTypeHeader: [Headers.jsonContentType],
      },
    );
  }

  @override
  void close({bool force = false}) {}
}
