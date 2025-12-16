import 'package:flutter/foundation.dart' hide Category;
import 'package:isar/isar.dart';
import 'package:path_provider/path_provider.dart';
import '../../data/models/product_model.dart';
import '../../data/models/category_model.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/order_model.dart';

/// Database Service (Singleton Pattern)
/// خدمة قاعدة البيانات باستخدام نمط Singleton
/// 
/// تطبيق مبادئ SOLID:
/// - Single Responsibility: مسؤولة فقط عن عمليات قاعدة البيانات
/// - Dependency Inversion: توفر واجهة للتفاعل مع قاعدة البيانات
class DatabaseService {
  // Singleton instance
  static DatabaseService? _instance;
  static Isar? _isar;

  // Private constructor
  DatabaseService._();

  /// الحصول على instance الوحيد من الخدمة (Singleton Pattern)
  static DatabaseService get instance {
    _instance ??= DatabaseService._();
    return _instance!;
  }

  /// الحصول على Isar instance
  Isar get isar {
    if (_isar == null) {
      throw Exception(
        'Database not initialized. Call initialize() first.',
      );
    }
    return _isar!;
  }

  /// تهيئة قاعدة البيانات
  Future<void> initialize() async {
    if (_isar != null) {
      debugPrint('Database already initialized');
      return;
    }

    try {
      final dir = await getApplicationDocumentsDirectory();
      
      _isar = await Isar.open(
        [
          ProductSchema,
          CategorySchema,
          CartItemSchema,
          OrderSchema,
        ],
        directory: dir.path,
        name: 'ecommerce_db',
        inspector: true, // Enable Isar Inspector for debugging
      );

      debugPrint('Database initialized successfully');
      
      // Initialize default categories if empty
      await _initializeDefaultCategories();
    } catch (e) {
      debugPrint('Error initializing database: $e');
      rethrow;
    }
  }

  /// تهيئة الفئات الافتراضية
  Future<void> _initializeDefaultCategories() async {
    try {
      final count = await isar.categorys.count();
      if (count == 0) {
        final defaultCategories = [
          Category(name: 'إلكترونيات', icon: '📱', color: '#2196F3'),
          Category(name: 'ملابس', icon: '👕', color: '#E91E63'),
          Category(name: 'طعام', icon: '🍕', color: '#FF9800'),
          Category(name: 'كتب', icon: '📚', color: '#4CAF50'),
          Category(name: 'رياضة', icon: '⚽', color: '#F44336'),
          Category(name: 'منزل', icon: '🏠', color: '#9C27B0'),
          Category(name: 'أخرى', icon: '📦', color: '#607D8B'),
        ];

        await isar.writeTxn(() async {
          await isar.categorys.putAll(defaultCategories);
        });

        debugPrint('Default categories initialized');
      }
    } catch (e) {
      debugPrint('Error initializing default categories: $e');
    }
  }

  /// إغلاق قاعدة البيانات
  Future<void> close() async {
    await _isar?.close();
    _isar = null;
    debugPrint('Database closed');
  }

  // ============================================================
  // Generic CRUD Operations
  // ============================================================

  /// إضافة كائن جديد
  Future<Id> create<T>(T object) async {
    try {
      late Id id;
      await isar.writeTxn(() async {
        id = await isar.collection<T>().put(object);
      });
      debugPrint('Created $T with ID: $id');
      return id;
    } catch (e) {
      debugPrint('Error creating $T: $e');
      rethrow;
    }
  }

  /// إضافة عدة كائنات
  Future<List<Id>> createAll<T>(List<T> objects) async {
    try {
      late List<Id> ids;
      await isar.writeTxn(() async {
        ids = await isar.collection<T>().putAll(objects);
      });
      debugPrint('Created ${ids.length} $T objects');
      return ids;
    } catch (e) {
      debugPrint('Error creating $T objects: $e');
      rethrow;
    }
  }

  /// الحصول على كائن بواسطة ID
  Future<T?> getById<T>(Id id) async {
    try {
      final object = await isar.collection<T>().get(id);
      return object;
    } catch (e) {
      debugPrint('Error getting $T by ID: $e');
      rethrow;
    }
  }

  /// الحصول على جميع الكائنات
  Future<List<T>> getAll<T>() async {
    try {
      final objects = await isar.collection<T>().where().findAll();
      return objects;
    } catch (e) {
      debugPrint('Error getting all $T: $e');
      rethrow;
    }
  }

  /// تحديث كائن
  Future<void> update<T>(T object) async {
    try {
      await isar.writeTxn(() async {
        await isar.collection<T>().put(object);
      });
      debugPrint('Updated $T');
    } catch (e) {
      debugPrint('Error updating $T: $e');
      rethrow;
    }
  }

  /// حذف كائن بواسطة ID
  Future<bool> delete<T>(Id id) async {
    try {
      late bool success;
      await isar.writeTxn(() async {
        success = await isar.collection<T>().delete(id);
      });
      debugPrint('Deleted $T with ID: $id');
      return success;
    } catch (e) {
      debugPrint('Error deleting $T: $e');
      rethrow;
    }
  }

  /// حذف جميع الكائنات من نوع معين
  Future<int> deleteAll<T>() async {
    try {
      final count = await isar.collection<T>().count();
      await isar.writeTxn(() async {
        await isar.collection<T>().clear();
      });
      debugPrint('Deleted $count $T objects');
      return count;
    } catch (e) {
      debugPrint('Error deleting all $T: $e');
      rethrow;
    }
  }

  /// عدد الكائنات
  Future<int> count<T>() async {
    try {
      final count = await isar.collection<T>().count();
      return count;
    } catch (e) {
      debugPrint('Error counting $T: $e');
      rethrow;
    }
  }

  // ============================================================
  // Product Specific Operations
  // ============================================================

  /// البحث عن منتجات
  Future<List<Product>> searchProducts(String query) async {
    try {
      final products = await isar.products
          .filter()
          .nameContains(query, caseSensitive: false)
          .or()
          .descriptionContains(query, caseSensitive: false)
          .findAll();
      return products;
    } catch (e) {
      debugPrint('Error searching products: $e');
      rethrow;
    }
  }

  /// الحصول على منتجات حسب الفئة
  Future<List<Product>> getProductsByCategory(String category) async {
    try {
      final products = await isar.products
          .filter()
          .categoryEqualTo(category)
          .findAll();
      return products;
    } catch (e) {
      debugPrint('Error getting products by category: $e');
      rethrow;
    }
  }

  /// الحصول على المنتجات المتوفرة
  Future<List<Product>> getAvailableProducts() async {
    try {
      final products = await isar.products
          .filter()
          .stockGreaterThan(0)
          .and()
          .isActiveEqualTo(true)
          .findAll();
      return products;
    } catch (e) {
      debugPrint('Error getting available products: $e');
      rethrow;
    }
  }

  // ============================================================
  // Cart Specific Operations
  // ============================================================

  /// إضافة منتج للسلة أو زيادة الكمية
  Future<void> addToCart(Product product, int quantity) async {
    try {
      // Check if product already in cart
      final existingItem = await isar.cartItems
          .filter()
          .productIdEqualTo(product.id)
          .findFirst();

      await isar.writeTxn(() async {
        if (existingItem != null) {
          // Update quantity
          existingItem.quantity += quantity;
          await isar.cartItems.put(existingItem);
        } else {
          // Add new item
          final cartItem = CartItem(
            productId: product.id,
            productName: product.name,
            productPrice: product.price,
            productImage: product.imageUrl,
            quantity: quantity,
            addedAt: DateTime.now(),
          );
          await isar.cartItems.put(cartItem);
        }
      });
      debugPrint('Added to cart: ${product.name}');
    } catch (e) {
      debugPrint('Error adding to cart: $e');
      rethrow;
    }
  }

  /// تحديث كمية عنصر في السلة
  Future<void> updateCartItemQuantity(Id cartItemId, int quantity) async {
    try {
      final item = await isar.cartItems.get(cartItemId);
      if (item != null) {
        await isar.writeTxn(() async {
          item.quantity = quantity;
          await isar.cartItems.put(item);
        });
        debugPrint('Updated cart item quantity');
      }
    } catch (e) {
      debugPrint('Error updating cart item quantity: $e');
      rethrow;
    }
  }

  /// حساب إجمالي السلة
  Future<double> getCartTotal() async {
    try {
      final items = await isar.cartItems.where().findAll();
      final total = items.fold<double>(
        0.0,
        (sum, item) => sum + item.totalPrice,
      );
      return total;
    } catch (e) {
      debugPrint('Error calculating cart total: $e');
      rethrow;
    }
  }

  /// مسح السلة
  Future<void> clearCart() async {
    try {
      await isar.writeTxn(() async {
        await isar.cartItems.clear();
      });
      debugPrint('Cart cleared');
    } catch (e) {
      debugPrint('Error clearing cart: $e');
      rethrow;
    }
  }

  // ============================================================
  // Watch/Listen Operations (Reactive)
  // ============================================================

  /// مراقبة تغييرات المنتجات
  Stream<List<Product>> watchProducts() {
    return isar.products.where().watch(fireImmediately: true);
  }

  /// مراقبة تغييرات السلة
  Stream<List<CartItem>> watchCart() {
    return isar.cartItems.where().watch(fireImmediately: true);
  }

  /// مراقبة تغييرات الطلبات
  Stream<List<Order>> watchOrders() {
    return isar.orders.where().watch(fireImmediately: true);
  }
}
