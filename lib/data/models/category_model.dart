import 'package:isar/isar.dart';

part 'category_model.g.dart';

/// Category Model
/// نموذج الفئة
@collection
class Category {
  Id id = Isar.autoIncrement;

  @Index(unique: true)
  late String name;

  String? icon;

  String? color;

  int productsCount;

  // Constructor
  Category({
    this.id = Isar.autoIncrement,
    required this.name,
    this.icon,
    this.color,
    this.productsCount = 0,
  });

  // Empty constructor
  Category.empty()
      : name = '',
        productsCount = 0;

  // CopyWith
  Category copyWith({
    Id? id,
    String? name,
    String? icon,
    String? color,
    int? productsCount,
  }) {
    return Category(
      id: id ?? this.id,
      name: name ?? this.name,
      icon: icon ?? this.icon,
      color: color ?? this.color,
      productsCount: productsCount ?? this.productsCount,
    );
  }

  // To JSON
  Map<String, dynamic> toJson() {
    return {
      'id': id,
      'name': name,
      'icon': icon,
      'color': color,
      'productsCount': productsCount,
    };
  }

  // From JSON
  factory Category.fromJson(Map<String, dynamic> json) {
    return Category(
      id: json['id'] ?? Isar.autoIncrement,
      name: json['name'] ?? '',
      icon: json['icon'],
      color: json['color'],
      productsCount: json['productsCount'] ?? 0,
    );
  }

  @override
  String toString() {
    return 'Category{id: $id, name: $name, productsCount: $productsCount}';
  }
}
