import 'package:dio/dio.dart';
import 'package:flutter/widgets.dart';

import '../domain/notice.dart';
import '../domain/notice_failure.dart';
import '../domain/notice_repository.dart';
import 'notice_dto.dart';

class NoticeRepositoryImpl implements NoticeRepository {
  NoticeRepositoryImpl(this._dio);

  final Dio _dio;

  @override
Future<List<Notice>> fetchNotices({bool unreadOnly = false}) async {
  try {
    final response = await _dio.get<Map<String, dynamic>>(
      '/notices',
      queryParameters: unreadOnly ? {'filter': 'unread'} : null,
    );

    final list = (response.data!['notices'] as List)
        .cast<Map<String, dynamic>>();

    return list.map(NoticeDto.fromJson).toList();
  } catch (error, stackTrace) {
    debugPrint('Fetch notices error: $error');
    debugPrintStack(stackTrace: stackTrace);
    throw const LoadFailure();
  }
}

  @override
  Future<void> markRead(String id) async {
    try {
      await _dio.post<Map<String, dynamic>>('/notices/$id/read');
    } on Object {
      throw const SaveFailure();
    }
  }

  @override
  Future<int> markAllRead() async {
    try {
      final response = await _dio.post<Map<String, dynamic>>(
        '/notices/read-all',
      );
      return (response.data!['updated'] as num).toInt();
    } on Object {
      throw const SaveFailure();
    }
  }
}
