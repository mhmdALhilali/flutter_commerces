import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:isar/isar.dart';
import '../../data/models/cart_item_model.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/cart_repository.dart';

/// Cart Controller
/// إدارة حالة السلة باستخدام GetX
class CartController extends GetxController {
  final CartRepository _cartRepository;

  CartController(this._cartRepository);

  // Observables
  final RxList<CartItem> cartItems = <CartItem>[].obs;
  final RxDouble totalAmount = 0.0.obs;
  final RxInt itemsCount = 0.obs;
  final RxBool isLoading = false.obs;

  @override
  void onInit() {
    super.onInit();
    // مراقبة تغييرات السلة وتحديث البيانات تلقائياً
    _bindCartStream();
  }

  /// ربط stream السلة
  void _bindCartStream() {
    cartItems.bindStream(_cartRepository.watchCart());
    ever(cartItems, (_) => _calculateTotals());
  }

  /// حساب الإجماليات
  void _calculateTotals() {
    double total = 0;
    int count = 0;
    for (var item in cartItems) {
      total += item.totalPrice;
      count += item.quantity;
    }
    totalAmount.value = total;
    itemsCount.value = count;
  }

  /// إضافة للسلة
  Future<void> addToCart(Product product, {int quantity = 1}) async {
    try {
      await _cartRepository.addToCart(product, quantity);
      Get.snackbar(
        'تم الإضافة',
        'تم إضافة ${product.name} للسلة',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
        duration: const Duration(seconds: 1),
      );
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'محاولة غير صالحة: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// تحديث الكمية
  Future<void> updateQuantity(Id itemId, int quantity) async {
    try {
      await _cartRepository.updateQuantity(itemId, quantity);
    } catch (e) {
      // التعامل الصامت أو إظهار رسالة
      debugPrint('Error updating quantity: $e');
    }
  }

  /// حذف عنصر
  Future<void> removeItem(Id itemId) async {
    try {
      await _cartRepository.removeFromCart(itemId);
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل الحذف: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// مسح السلة
  Future<void> clearCart() async {
    try {
      await _cartRepository.clearCart();
      Get.snackbar(
        'نجاح',
        'تم إفراغ السلة',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.blue,
        colorText: Colors.white,
      );
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل إفراغ السلة: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }
}
