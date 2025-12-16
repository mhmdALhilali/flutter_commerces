import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:cached_network_image/cached_network_image.dart';
import '../../controllers/product_controller.dart';
import '../../controllers/cart_controller.dart';
import '../../../data/models/product_model.dart';
import '../../../core/constants/app_constants.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';

class ProductDetailScreen extends GetView<ProductController> {
  const ProductDetailScreen({super.key});

  @override
  Widget build(BuildContext context) {
    final Product product = Get.arguments as Product;
    final cartController = Get.find<CartController>();
    
    // Check if arguments were passed
    // Note: product is passed, but we might want to listen to updates if edited
    // For simplicity, we assume static data or fetch fresh in controller if detailed endpoint existed
    
    return Scaffold(
      body: CustomScrollView(
        slivers: [
          // App Bar with Image
          SliverAppBar(
            expandedHeight: 400,
            pinned: true,
            flexibleSpace: FlexibleSpaceBar(
              background: Stack(
                fit: StackFit.expand,
                children: [
                  Hero(
                    tag: 'product_${product.id}',
                    child: product.imageUrl != null && product.imageUrl!.isNotEmpty
                        ? (product.imageUrl!.startsWith('http')
                            ? CachedNetworkImage(
                                imageUrl: product.imageUrl!,
                                fit: BoxFit.cover,
                              )
                            : Image.asset(product.imageUrl!, fit: BoxFit.cover)) // Assume logic for non-http
                        : Image.network(AppConstants.placeholderImage, fit: BoxFit.cover),
                  ),
                  // Gradient for better text visibility
                  Container(
                    decoration: BoxDecoration(
                      gradient: LinearGradient(
                        begin: Alignment.topCenter,
                        end: Alignment.bottomCenter,
                        colors: [
                          Colors.black.withOpacity(0.3),
                          Colors.transparent,
                          Colors.black.withOpacity(0.1),
                        ],
                      ),
                    ),
                  ),
                ],
              ),
            ),
            actions: [
              IconButton(
                icon: const Icon(Icons.edit, color: Colors.white),
                onPressed: () => controller.goToEditProduct(product),
              ),
              IconButton(
                icon: const Icon(Icons.delete, color: Colors.white),
                onPressed: () {
                  Get.defaultDialog(
                    title: 'حذف المنتج',
                    middleText: 'هل أنت متأكد من حذف هذا المنتج؟',
                    textConfirm: 'حذف',
                    textCancel: 'إلغاء',
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                       controller.deleteProduct(product.id);
                       Get.back(); // close dialog
                       Get.back(); // go back to list
                    }
                  );
                },
              ),
            ],
          ),
          
          // Details
          SliverToBoxAdapter(
            child: Container(
              decoration: const BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
              ),
              child: Padding(
                padding: const EdgeInsets.all(24.0),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Handle and Category
                    Center(
                      child: Container(
                        width: 50,
                        height: 5,
                        decoration: BoxDecoration(
                          color: Colors.grey[300],
                          borderRadius: BorderRadius.circular(10),
                        ),
                      ),
                    ),
                    const SizedBox(height: 20),
                    
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Expanded(
                          child: Text(
                            product.name,
                            style: AppTextStyles.headlineSmall,
                          ),
                        ),
                        Text(
                          product.formattedPrice,
                          style: AppTextStyles.headlineSmall.copyWith(
                            color: AppColors.primary,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 8),
                    
                    Container(
                      padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 6),
                      decoration: BoxDecoration(
                        color: AppColors.primaryLight.withOpacity(0.2),
                        borderRadius: BorderRadius.circular(20),
                      ),
                      child: Text(
                        product.category,
                        style: AppTextStyles.labelLarge.copyWith(color: AppColors.primary),
                      ),
                    ),
                    
                    const SizedBox(height: 24),
                    
                    const Divider(),
                    
                    const SizedBox(height: 16),
                    
                    Text(
                      'الوصف',
                      style: AppTextStyles.titleLarge,
                    ),
                    const SizedBox(height: 8),
                    Text(
                      product.description,
                      style: AppTextStyles.bodyLarge.copyWith(height: 1.6),
                    ),
                    
                    const SizedBox(height: 30),
                    
                    // Stock Info
                    Row(
                      children: [
                        Icon(
                          product.isInStock ? Icons.check_circle : Icons.error,
                          color: product.isInStock ? AppColors.success : AppColors.error,
                        ),
                        const SizedBox(width: 8),
                        Text(
                          product.isInStock ? 'متوفر في المخزون (${product.stock})' : 'غير متوفر',
                          style: AppTextStyles.bodyMedium,
                        ),
                      ],
                    ),
                    
                    const SizedBox(height: 100), // Spacing for FAB
                  ],
                ),
              ),
            ),
          ),
        ],
      ),
      bottomSheet: Container(
        padding: const EdgeInsets.all(16),
        decoration: BoxDecoration(
          color: Colors.white,
          boxShadow: [
             BoxShadow(
              color: Colors.black.withOpacity(0.05),
              blurRadius: 10,
              offset: const Offset(0, -5),
            ),
          ],
        ),
        child: SafeArea(
          child: SizedBox(
            width: double.infinity,
            height: 55,
            child: ElevatedButton.icon(
              onPressed: product.isOutOfStock 
                  ? null 
                  : () => cartController.addToCart(product),
              icon: const Icon(Icons.shopping_cart),
              label: const Text('إضافة للسلة'),
              style: ElevatedButton.styleFrom(
                shape: RoundedRectangleBorder(
                  borderRadius: BorderRadius.circular(16),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
