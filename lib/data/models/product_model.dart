import 'package:isar/isar.dart';

part 'product_model.g.dart';

/// Product Model
/// نموذج المنتج مع Isar annotations
@collection
class Product {
  Id id = Isar.autoIncrement; // Auto-increment ID

  @Index()
  late String name;

  late String description;

  late double price;

  String? imageUrl;

  @Index()
  late String category;

  late int stock;

  @Index()
  late DateTime createdAt;

  DateTime? updatedAt;

  bool isActive;

  // Constructor
  Product({
    this.id = Isar.autoIncrement,
    required this.name,
    required this.description,
    required this.price,
    this.imageUrl,
    required this.category,
    required this.stock,
    required this.createdAt,
    this.updatedAt,
    this.isActive = true,
  });

  // Empty constructor for Isar
  Product.empty()
      : name = '',
        description = '',
        price = 0.0,
        category = '',
        stock = 0,
        createdAt = DateTime.now(),
        isActive = true;

  // CopyWith method
  Product copyWith({
    Id? id,
    String? name,
    String? description,
    double? price,
    String? imageUrl,
    String? category,
    int? stock,
    DateTime? createdAt,
    DateTime? updatedAt,
    bool? isActive,
  }) {
    return Product(
      id: id ?? this.id,
      name: name ?? this.name,
      description: description ?? this.description,
      price: price ?? this.price,
      imageUrl: imageUrl ?? this.imageUrl,
      category: category ?? this.category,
      stock: stock ?? this.stock,
      createdAt: createdAt ?? this.createdAt,
      updatedAt: updatedAt ?? this.updatedAt,
      isActive: isActive ?? this.isActive,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'description': description,
      'price': price,
      'imageUrl': imageUrl,
      'category': category,
      'stock': stock,
      'createdAt': createdAt.toIso8601String(),
      'updatedAt': updatedAt?.toIso8601String(),
      'isActive': isActive,
    };
  }

  // From JSON
  factory Product.fromJson(Map<String, dynamic> json) {
    return Product(
      id: json['id'] ?? Isar.autoIncrement,
      name: json['name'] ?? '',
      description: json['description'] ?? '',
      price: (json['price'] ?? 0.0).toDouble(),
      imageUrl: json['imageUrl'],
      category: json['category'] ?? '',
      stock: json['stock'] ?? 0,
      createdAt: json['createdAt'] != null
          ? DateTime.parse(json['createdAt'])
          : DateTime.now(),
      updatedAt: json['updatedAt'] != null
          ? DateTime.parse(json['updatedAt'])
          : null,
      isActive: json['isActive'] ?? true,
    );
  }

  // Helper methods
  bool get isInStock => stock > 0;
  bool get isLowStock => stock > 0 && stock <= 5;
  bool get isOutOfStock => stock <= 0;

  String get formattedPrice {
    // Note: requires Get import or context, but for simplicity assuming Get is available
    // If not, this getter should be moved to an extension or controller
    // For now, returning simple string, will be localized in UI
    return '${price.toStringAsFixed(2)}'; 
  }

  @override
  String toString() {
    return 'Product{id: $id, name: $name, price: $price, category: $category, stock: $stock}';
  }

  @override
  bool operator ==(Object other) {
    if (identical(this, other)) return true;
    return other is Product && other.id == id;
  }

  @override
  int get hashCode => id.hashCode;
}
