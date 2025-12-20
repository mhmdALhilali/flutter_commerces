import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../controllers/cart_controller.dart';
import '../../../core/theme/app_colors.dart';
import '../../../core/theme/app_text_styles.dart';
import 'package:cached_network_image/cached_network_image.dart';

class CartScreen extends GetView<CartController> {
  const CartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text('cart_title'.tr),
        actions: [
          IconButton(
            icon: const Icon(Icons.delete_sweep),
            onPressed: () {
              if (controller.cartItems.isNotEmpty) {
                 Get.defaultDialog(
                    title: 'clear_cart'.tr,
                    middleText: 'clear_cart_confirm'.tr,
                    textConfirm: 'delete'.tr,
                    textCancel: 'cancel'.tr,
                    confirmTextColor: Colors.white,
                    onConfirm: () {
                       controller.clearCart();
                       Get.back();
                    }
                  );
              }
            },
            tooltip: 'clear_cart'.tr,
          ),
        ],
      ),
      body: Obx(() {
        if (controller.cartItems.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.remove_shopping_cart_outlined, size: 80, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'cart_empty'.tr,
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.grey),
                ),
                const SizedBox(height: 24),
                ElevatedButton(
                  onPressed: () {
                    // Navigate to home logic, or specific tab
                    // For now simplest is back if pushed
                  },
                  child: Text('shop_now'.tr),
                ),
              ],
            ),
          );
        }

        return Column(
          children: [
            Expanded(
              child: ListView.separated(
                padding: const EdgeInsets.all(16),
                itemCount: controller.cartItems.length,
                separatorBuilder: (ctx, i) => const Divider(height: 24),
                itemBuilder: (context, index) {
                  final item = controller.cartItems[index];
                  return Dismissible(
                    key: Key(item.id.toString()),
                    direction: DismissDirection.endToStart,
                    background: Container(
                      alignment: Alignment.centerLeft,
                      padding: const EdgeInsets.only(left: 20),
                      color: AppColors.error,
                      child: const Icon(Icons.delete, color: Colors.white),
                    ),
                    onDismissed: (direction) {
                       controller.removeItem(item.id);
                    },
                    child: Row(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        // Image
                        Container(
                          width: 80,
                          height: 80,
                          decoration: BoxDecoration(
                            color: Colors.grey[100],
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: ClipRRect(
                            borderRadius: BorderRadius.circular(12),
                            child: item.productImage != null && item.productImage!.isNotEmpty
                                ? CachedNetworkImage(
                                    imageUrl: item.productImage!,
                                    fit: BoxFit.cover,
                                    errorWidget: (_,__,___) => const Icon(Icons.image_not_supported),
                                  )
                                : const Icon(Icons.shopping_bag, size: 40, color: Colors.grey),
                          ),
                        ),
                        const SizedBox(width: 16),
                        // Info
                        Expanded(
                          child: Column(
                            crossAxisAlignment: CrossAxisAlignment.start,
                            children: [
                              Text(
                                item.productName,
                                style: AppTextStyles.titleMedium,
                                maxLines: 2,
                                overflow: TextOverflow.ellipsis,
                              ),
                              const SizedBox(height: 4),
                              Text(
                                '${item.productPrice.toStringAsFixed(2)} ${'currency'.tr}',
                                style: AppTextStyles.bodyMedium.copyWith(color: AppColors.primary),
                              ),
                              const SizedBox(height: 8),
                              // Quantity Controls
                              Container(
                                decoration: BoxDecoration(
                                  color: Colors.grey[100],
                                  borderRadius: BorderRadius.circular(8),
                                ),
                                child: Row(
                                  mainAxisSize: MainAxisSize.min,
                                  children: [
                                    IconButton(
                                      icon: const Icon(Icons.remove, size: 16),
                                      onPressed: () {
                                        if(item.quantity > 1) {
                                          controller.updateQuantity(item.id, item.quantity - 1);
                                        }
                                      },
                                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                      padding: EdgeInsets.zero,
                                    ),
                                    Text(
                                      '${item.quantity}',
                                      style: AppTextStyles.labelLarge,
                                    ),
                                    IconButton(
                                      icon: const Icon(Icons.add, size: 16),
                                      onPressed: () {
                                        controller.updateQuantity(item.id, item.quantity + 1);
                                      },
                                      constraints: const BoxConstraints(minWidth: 32, minHeight: 32),
                                      padding: EdgeInsets.zero,
                                    ),
                                  ],
                                ),
                              ),
                            ],
                          ),
                        ),
                        // Total Price for item
                        Column(
                          crossAxisAlignment: CrossAxisAlignment.end,
                          children: [
                            Text(
                              item.formattedTotalPrice,
                              style: AppTextStyles.titleMedium.copyWith(fontWeight: FontWeight.bold),
                            ),
                            IconButton(
                              icon: const Icon(Icons.close, color: Colors.grey, size: 20),
                              onPressed: () => controller.removeItem(item.id),
                            ),
                          ],
                        ),
                      ],
                    ),
                  );
                },
              ),
            ),
            
            // Checkout Section
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: const BorderRadius.vertical(top: Radius.circular(24)),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withOpacity(0.05),
                    blurRadius: 10,
                    offset: const Offset(0, -5),
                  ),
                ],
              ),
              child: SafeArea(
                child: Column(
                  mainAxisSize: MainAxisSize.min,
                  children: [
                    Row(
                      mainAxisAlignment: MainAxisAlignment.spaceBetween,
                      children: [
                         Text(
                          '${'total'.tr} :',
                          style: AppTextStyles.titleMedium,
                        ),
                        Text(
                          '${controller.totalAmount.value.toStringAsFixed(2)} ${'currency'.tr}',
                          style: AppTextStyles.headlineSmall.copyWith(color: AppColors.primary),
                        ),
                      ],
                    ),
                    const SizedBox(height: 16),
                    SizedBox(
                      width: double.infinity,
                      height: 55,
                      child: ElevatedButton(
                        onPressed: () {
                           // Navigate to checkout
                           Get.snackbar('coming_soon'.tr, 'payment_coming_soon'.tr);
                        },
                        style: ElevatedButton.styleFrom(
                          shape: RoundedRectangleBorder(
                             borderRadius: BorderRadius.circular(16)
                          ),
                        ),
                        child: Text('checkout'.tr),
                      ),
                    ),
                  ],
                ),
              ),
            ),
          ],
        );
      }),
    );
  }
}
