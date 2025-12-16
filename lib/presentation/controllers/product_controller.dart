import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:isar/isar.dart';
import '../../data/models/product_model.dart';
import '../../data/repositories/product_repository.dart';
import '../../core/routes/app_routes.dart';

/// Product Controller
/// إدارة حالة المنتجات باستخدام GetX
class ProductController extends GetxController {
  final ProductRepository _productRepository;

  ProductController(this._productRepository);

  // Observables
  final RxList<Product> products = <Product>[].obs;
  final RxList<Product> filteredProducts = <Product>[].obs;
  final RxBool isLoading = false.obs;
  final RxString error = ''.obs;
  final RxString searchQuery = ''.obs;
  final RxString selectedCategory = ''.obs;

  @override
  void onInit() {
    super.onInit();
    fetchProducts();
  }

  /// جلب جميع المنتجات
  Future<void> fetchProducts() async {
    isLoading.value = true;
    error.value = '';
    try {
      final result = await _productRepository.getAllProducts();
      products.assignAll(result);
      _applyFilters();
    } catch (e) {
      error.value = e.toString();
      Get.snackbar(
        'خطأ',
        'فشل في تحميل المنتجات',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// إضافة منتج جديد
  Future<void> addProduct(Product product) async {
    isLoading.value = true;
    try {
      await _productRepository.addProduct(product);
      Get.snackbar(
        'نجاح',
        'تم إضافة المنتج بنجاح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await fetchProducts();
      Get.back(); // العودة للشاشة السابقة
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل في إضافة المنتج: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// تحديث منتج
  Future<void> updateProduct(Product product) async {
    isLoading.value = true;
    try {
      await _productRepository.updateProduct(product);
      Get.snackbar(
        'نجاح',
        'تم تحديث المنتج بنجاح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await fetchProducts();
      Get.back();
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل في تحديث المنتج: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    } finally {
      isLoading.value = false;
    }
  }

  /// حذف منتج
  Future<void> deleteProduct(Id id) async {
    try {
      await _productRepository.deleteProduct(id);
      Get.snackbar(
        'نجاح',
        'تم حذف المنتج بنجاح',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.green,
        colorText: Colors.white,
      );
      await fetchProducts();
    } catch (e) {
      Get.snackbar(
        'خطأ',
        'فشل في حذف المنتج: $e',
        snackPosition: SnackPosition.BOTTOM,
        backgroundColor: Colors.red,
        colorText: Colors.white,
      );
    }
  }

  /// البحث
  void search(String query) {
    searchQuery.value = query;
    _applyFilters();
  }

  /// فلترة بالفئة
  void filterByCategory(String category) {
    if (selectedCategory.value == category) {
      selectedCategory.value = ''; // إلغاء الفلتر
    } else {
      selectedCategory.value = category;
    }
    _applyFilters();
  }

  /// تطبيق الفلاتر
  void _applyFilters() {
    var result = products.toList();

    // تطبيق البحث
    if (searchQuery.isNotEmpty) {
      result = result.where((p) {
        return p.name.toLowerCase().contains(searchQuery.value.toLowerCase()) ||
            p.description.toLowerCase().contains(searchQuery.value.toLowerCase());
      }).toList();
    }

    // تطبيق فلتر الفئة
    if (selectedCategory.isNotEmpty) {
      result = result.where((p) => p.category == selectedCategory.value).toList();
    }

    filteredProducts.assignAll(result);
  }

  /// الانتقال لشاشة إضافة منتج
  void goToAddProduct() {
    Get.toNamed(AppRoutes.addProduct);
  }

  /// الانتقال لشاشة تفاصيل المنتج
  void goToProductDetail(Product product) {
    Get.toNamed(AppRoutes.productDetail, arguments: product);
  }

  /// الانتقال لشاشة تعديل المنتج
  void goToEditProduct(Product product) {
    Get.toNamed(AppRoutes.editProduct, arguments: product);
  }
}
