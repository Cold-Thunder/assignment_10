class Product {
  final String? id;
  final String? shopId;
  final String name;
  final String category;
  final double purchasePrice;
  final double sellingPrice;
  final double lowStock;
  double quantity;
  String unit;
  final DateTime createdAt;
  final DateTime? expireAt;

  Product({
    this.id,
    this.shopId,
    required this.name,
    required this.category,
    required this.purchasePrice,
    required this.sellingPrice,
    required this.lowStock,
    required this.quantity,
    this.unit = 'piece',
    DateTime? createdAt,
    this.expireAt,
  }) : createdAt = createdAt ?? DateTime.now();

  Product copyWith({
    String? id,
    String? shopId,
    String? name,
    String? category,
    double? purchasePrice,
    double? sellingPrice,
    double? lowStock,
    double? quantity,
    String? unit,
    DateTime? createdAt,
    DateTime? expireAt,
  }) {
    return Product(
      id: id ?? this.id,
      shopId: shopId ?? this.shopId,
      name: name ?? this.name,
      category: category ?? this.category,
      purchasePrice: purchasePrice ?? this.purchasePrice,
      sellingPrice: sellingPrice ?? this.sellingPrice,
      lowStock: lowStock ?? this.lowStock,
      quantity: quantity ?? this.quantity,
      unit: unit ?? this.unit,
      createdAt: createdAt ?? this.createdAt,
      expireAt: expireAt ?? this.expireAt
    );
  }

  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] as String,
      shopId: json['shop_id'] as String,
      name: json['name'] as String,
      category: json['category'] as String,
      purchasePrice: (json['purchasePrice'] as num).toDouble(),
      sellingPrice: (json['sellingPrice'] as num).toDouble(),
      lowStock: (json['lowStock'] as num).toDouble(),
      quantity: (json['quantity'] as num).toDouble(),
      unit: json['unit'] as String? ?? 'piece',
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'] as String)
          : null,
          expireAt: json['expireAt'] != null
          ? DateTime.parse(json['expireAt'] as String)
          : null,
    );
  }

  Map<String, dynamic> toJson() {
    return {
      'id': id,
      "shop_id": shopId,
      'name': name,
      'category': category,
      'purchasePrice': purchasePrice,
      'sellingPrice': sellingPrice,
      'lowStock': lowStock,
      'quantity': quantity,
      'unit': unit,
      'createdAt': createdAt.toIso8601String(),
      'expireAt': expireAt?.toIso8601String()
    };
  }
}