import 'package:isar/isar.dart';
import '../models/product_model.dart';

/// Product Repository Interface
/// واجهة Repository للمنتجات
/// 
/// تطبيق مبادئ SOLID:
/// - Interface Segregation: واجهة مخصصة للمنتجات فقط
/// - Dependency Inversion: Controllers تعتمد على هذه الواجهة وليس التطبيق المباشر
abstract class ProductRepository {
  /// الحصول على جميع المنتجات
  Future<List<Product>> getAllProducts();

  /// الحصول على منتج بواسطة ID
  Future<Product?> getProductById(Id id);

  /// إضافة منتج جديد
  Future<Id> addProduct(Product product);

  /// تحديث منتج
  Future<void> updateProduct(Product product);

  /// حذف منتج
  Future<bool> deleteProduct(Id id);

  /// البحث عن منتجات
  Future<List<Product>> searchProducts(String query);

  /// الحصول على منتجات حسب الفئة
  Future<List<Product>> getProductsByCategory(String category);

  /// الحصول على المنتجات المتوفرة فقط
  Future<List<Product>> getAvailableProducts();

  /// الحصول على عدد المنتجات
  Future<int> getProductsCount();

  /// مراقبة تغييرات المنتجات (Reactive)
  Stream<List<Product>> watchProducts();
}
