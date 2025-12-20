import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../../../core/theme/app_text_styles.dart';

class FavoritesScreen extends StatelessWidget {
  const FavoritesScreen({super.key});

  @override
  Widget build(BuildContext context) {
    // Placeholder list for now, to be connected to logic later
    final RxList<String> favorites = <String>[].obs; 

    return Scaffold(
      appBar: AppBar(
        title: Text('favorites_title'.tr),
      ),
      body: Obx(() {
        if (favorites.isEmpty) {
          return Center(
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                const Icon(Icons.favorite_border, size: 80, color: Colors.grey),
                const SizedBox(height: 16),
                Text(
                  'favorites_empty'.tr,
                  style: AppTextStyles.titleLarge.copyWith(color: Colors.grey),
                ),
              ],
            ),
          );
        }
        return const Center(child: Text("List of favorites"));
      }),
    );
  }
}
