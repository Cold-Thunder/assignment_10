
class LocalAccountModel {
  final String id;
  final String email;
  final String shopName;
  final String phone;
  final String countryCode;
  final String? ownerName;
  final String? shopId;
  final bool isCloudSynced;
  final DateTime createdAt;

  const LocalAccountModel({
    required this.id,
    required this.email,
    required this.shopName,
    required this.phone,
    required this.countryCode,
    this.ownerName,
    this.shopId,
    this.isCloudSynced = false,
    required this.createdAt,
  });

  LocalAccountModel copyWith({
    String? id,
    String? email,
    String? shopName,
    String? phone,
    String? countryCode,
    String? ownerName,
    String? shopId,
    bool? isCloudSynced,
    DateTime? createdAt,
  }) {
    return LocalAccountModel(
      id: id ?? this.id,
      email: email ?? this.email,
      shopName: shopName ?? this.shopName,
      phone: phone ?? this.phone,
      countryCode: countryCode ?? this.countryCode,
      ownerName: ownerName ?? this.ownerName,
      shopId: shopId ?? this.shopId,
      isCloudSynced: isCloudSynced ?? this.isCloudSynced,
      createdAt: createdAt ?? this.createdAt,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'email': email,
      'shop_name': shopName,
      'phone': phone,
      'country_code': countryCode,
      'owner_name': ownerName,
      'shop_id': shopId,
      'is_cloud_synced': isCloudSynced,
      'created_at': createdAt.toIso8601String(),
    };
  }

  factory LocalAccountModel.fromJson(Map<String, dynamic> json) {
    return LocalAccountModel(
      id: json['id'] as String,
      email: json['email'] as String,
      shopName: json['shop_name'] as String,
      phone: json['phone'] as String,
      countryCode: json['country_code'] as String,
      ownerName: json['owner_name'] as String?,
      shopId: json['shop_id'] as String?,
      isCloudSynced: json['is_cloud_synced'] as bool? ?? false,
      createdAt: DateTime.parse(json['created_at'] as String),
    );
  }
}
