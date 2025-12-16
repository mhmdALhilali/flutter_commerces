import 'package:isar/isar.dart';

part 'cart_item_model.g.dart';

/// Cart Item Model
/// نموذج عنصر السلة
@collection
class CartItem {
  Id id = Isar.autoIncrement;

  @Index()
  late int productId;

  late String productName;

  late double productPrice;

  String? productImage;

  late int quantity;

  late DateTime addedAt;

  // Constructor
  CartItem({
    this.id = Isar.autoIncrement,
    required this.productId,
    required this.productName,
    required this.productPrice,
    this.productImage,
    this.quantity = 1,
    required this.addedAt,
  });

  // Empty constructor
  CartItem.empty()
      : productId = 0,
        productName = '',
        productPrice = 0.0,
        quantity = 1,
        addedAt = DateTime.now();

  // CopyWith
  CartItem copyWith({
    Id? id,
    int? productId,
    String? productName,
    double? productPrice,
    String? productImage,
    int? quantity,
    DateTime? addedAt,
  }) {
    return CartItem(
      id: id ?? this.id,
      productId: productId ?? this.productId,
      productName: productName ?? this.productName,
      productPrice: productPrice ?? this.productPrice,
      productImage: productImage ?? this.productImage,
      quantity: quantity ?? this.quantity,
      addedAt: addedAt ?? this.addedAt,
    );
  }

  // Helper methods
  double get totalPrice => productPrice * quantity;

  String get formattedTotalPrice => '${totalPrice.toStringAsFixed(2)} ر.س';

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'productId': productId,
      'productName': productName,
      'productPrice': productPrice,
      'productImage': productImage,
      'quantity': quantity,
      'addedAt': addedAt.toIso8601String(),
    };
  }

  // From JSON
  factory CartItem.fromJson(Map<String, dynamic> json) {
    return CartItem(
      id: json['id'] ?? Isar.autoIncrement,
      productId: json['productId'] ?? 0,
      productName: json['productName'] ?? '',
      productPrice: (json['productPrice'] ?? 0.0).toDouble(),
      productImage: json['productImage'],
      quantity: json['quantity'] ?? 1,
      addedAt: json['addedAt'] != null
          ? DateTime.parse(json['addedAt'])
          : DateTime.now(),
    );
  }

  @override
  String toString() {
    return 'CartItem{id: $id, productName: $productName, quantity: $quantity, totalPrice: $totalPrice}';
  }
}
