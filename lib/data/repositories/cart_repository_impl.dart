import 'package:isar/isar.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';
import 'cart_repository.dart';
import '../../services/database/database_service.dart';

/// Cart Repository Implementation
/// تطبيق CartRepository
class CartRepositoryImpl implements CartRepository {
  final DatabaseService _databaseService;

  CartRepositoryImpl({
    DatabaseService? databaseService,
  }) : _databaseService = databaseService ?? DatabaseService.instance;

  @override
  Future<List<CartItem>> getCartItems() async {
    try {
      return await _databaseService.getAll<CartItem>();
    } catch (e) {
      throw Exception('فشل في الحصول على عناصر السلة: $e');
    }
  }

  @override
  Future<void> addToCart(Product product, int quantity) async {
    try {
      if (quantity <= 0) {
        throw Exception('الكمية يجب أن تكون أكبر من صفر');
      }

      if (product.stock < quantity) {
        throw Exception('الكمية المطلوبة غير متوفرة في المخزون');
      }

      await _databaseService.addToCart(product, quantity);
    } catch (e) {
      throw Exception('فشل في إضافة المنتج إلى السلة: $e');
    }
  }

  @override
  Future<void> updateQuantity(Id cartItemId, int quantity) async {
    try {
      if (quantity <= 0) {
        // If quantity is 0 or less, remove the item
        await removeFromCart(cartItemId);
        return;
      }

      await _databaseService.updateCartItemQuantity(cartItemId, quantity);
    } catch (e) {
      throw Exception('فشل في تحديث الكمية: $e');
    }
  }

  @override
  Future<bool> removeFromCart(Id cartItemId) async {
    try {
      return await _databaseService.delete<CartItem>(cartItemId);
    } catch (e) {
      throw Exception('فشل في حذف العنصر من السلة: $e');
    }
  }

  @override
  Future<void> clearCart() async {
    try {
      await _databaseService.clearCart();
    } catch (e) {
      throw Exception('فشل في مسح السلة: $e');
    }
  }

  @override
  Future<double> getCartTotal() async {
    try {
      return await _databaseService.getCartTotal();
    } catch (e) {
      throw Exception('فشل في حساب إجمالي السلة: $e');
    }
  }

  @override
  Future<int> getCartItemsCount() async {
    try {
      return await _databaseService.count<CartItem>();
    } catch (e) {
      throw Exception('فشل في عد عناصر السلة: $e');
    }
  }

  @override
  Stream<List<CartItem>> watchCart() {
    return _databaseService.watchCart();
  }
}
