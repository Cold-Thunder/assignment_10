import '../domain/notice.dart';

abstract final class NoticeDto {
  static Notice fromJson(Map<String, dynamic> json) {
    return Notice(
      id: json['id'] as String,
      category: NoticeCategory.values.firstWhere(
        (c) => c.name == json['category'],
        orElse: () => NoticeCategory.general,
      ),
      titleEn: json['title_en'] as String,
      titleBn: json['title_bn'] as String? ?? '',
      bodyEn: json['body_en'] as String,
      bodyBn: json['body_bn'] as String? ?? '',
      publishedAt: DateTime.parse(json['published_at'] as String).toLocal(),
      isRead: json['is_read'] as bool,
      link: json['link'] as String?,
    );
  }
}
