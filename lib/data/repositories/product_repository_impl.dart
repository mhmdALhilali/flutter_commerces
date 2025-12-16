import 'package:isar/isar.dart';
import '../models/product_model.dart';
import 'product_repository.dart';
import '../../services/database/database_service.dart';

/// Product Repository Implementation
/// تطبيق ProductRepository
/// 
/// تطبيق مبادئ SOLID:
/// - Single Responsibility: مسؤول فقط عن العمليات المتعلقة بالمنتجات
/// - Dependency Inversion: يعتمد على DatabaseService عبر Dependency Injection
/// - Open/Closed: يمكن إضافة implementations جديدة دون تعديل الكود الحالي
class ProductRepositoryImpl implements ProductRepository {
  final DatabaseService _databaseService;

  /// Constructor مع Dependency Injection
  ProductRepositoryImpl({
    DatabaseService? databaseService,
  }) : _databaseService = databaseService ?? DatabaseService.instance;

  @override
  Future<List<Product>> getAllProducts() async {
    try {
      return await _databaseService.getAll<Product>();
    } catch (e) {
      throw Exception('فشل في الحصول على المنتجات: $e');
    }
  }

  @override
  Future<Product?> getProductById(Id id) async {
    try {
      return await _databaseService.getById<Product>(id);
    } catch (e) {
      throw Exception('فشل في الحصول على المنتج: $e');
    }
  }

  @override
  Future<Id> addProduct(Product product) async {
    try {
      // Set timestamps
      product.createdAt = DateTime.now();
      product.updatedAt = DateTime.now();
      
      return await _databaseService.create<Product>(product);
    } catch (e) {
      throw Exception('فشل في إضافة المنتج: $e');
    }
  }

  @override
  Future<void> updateProduct(Product product) async {
    try {
      // Update timestamp
      product.updatedAt = DateTime.now();
      
      await _databaseService.update<Product>(product);
    } catch (e) {
      throw Exception('فشل في تحديث المنتج: $e');
    }
  }

  @override
  Future<bool> deleteProduct(Id id) async {
    try {
      return await _databaseService.delete<Product>(id);
    } catch (e) {
      throw Exception('فشل في حذف المنتج: $e');
    }
  }

  @override
  Future<List<Product>> searchProducts(String query) async {
    try {
      if (query.isEmpty) {
        return await getAllProducts();
      }
      return await _databaseService.searchProducts(query);
    } catch (e) {
      throw Exception('فشل في البحث عن المنتجات: $e');
    }
  }

  @override
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      return await _databaseService.getProductsByCategory(category);
    } catch (e) {
      throw Exception('فشل في الحصول على المنتجات حسب الفئة: $e');
    }
  }

  @override
  Future<List<Product>> getAvailableProducts() async {
    try {
      return await _databaseService.getAvailableProducts();
    } catch (e) {
      throw Exception('فشل في الحصول على المنتجات المتوفرة: $e');
    }
  }

  @override
  Future<int> getProductsCount() async {
    try {
      return await _databaseService.count<Product>();
    } catch (e) {
      throw Exception('فشل في عد المنتجات: $e');
    }
  }

  @override
  Stream<List<Product>> watchProducts() {
    return _databaseService.watchProducts();
  }
}
