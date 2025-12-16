import 'package:isar/isar.dart';
import '../models/cart_item_model.dart';
import '../models/product_model.dart';

/// Cart Repository Interface
/// واجهة Repository للسلة
abstract class CartRepository {
  /// الحصول على جميع عناصر السلة
  Future<List<CartItem>> getCartItems();

  /// إضافة منتج إلى السلة
  Future<void> addToCart(Product product, int quantity);

  /// تحديث كمية عنصر في السلة
  Future<void> updateQuantity(Id cartItemId, int quantity);

  /// حذف عنصر من السلة
  Future<bool> removeFromCart(Id cartItemId);

  /// مسح السلة بالكامل
  Future<void> clearCart();

  /// حساب إجمالي السلة
  Future<double> getCartTotal();

  /// عدد عناصر السلة
  Future<int> getCartItemsCount();

  /// مراقبة تغييرات السلة
  Stream<List<CartItem>> watchCart();
}
