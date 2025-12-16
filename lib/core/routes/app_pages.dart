import 'package:get/get.dart';
import '../../presentation/bindings/home_binding.dart';
import '../../presentation/bindings/product_binding.dart';
import '../../presentation/screens/home/home_screen.dart';
import '../../presentation/screens/products/add_edit_product_screen.dart';
import '../../presentation/screens/products/product_detail_screen.dart';
import '../../presentation/screens/products/products_screen.dart';
import '../../presentation/screens/cart/cart_screen.dart';
import '../../presentation/screens/splash/splash_screen.dart';
import 'app_routes.dart';

class AppPages {
  static final pages = [
    GetPage(
      name: AppRoutes.splash,
      page: () => const SplashScreen(),
    ),
    GetPage(
      name: AppRoutes.home,
      page: () => const HomeScreen(),
      binding: HomeBinding(), // We need to create this binding
    ),
    GetPage(
      name: AppRoutes.products,
      page: () => const ProductsScreen(),
      binding: ProductBinding(),
    ),
    GetPage(
      name: AppRoutes.productDetail,
      page: () => const ProductDetailScreen(),
      // Product binding is persistent or passed, but we can reuse if needed
    ),
    GetPage(
      name: AppRoutes.addProduct,
      page: () => const AddEditProductScreen(),
    ),
    GetPage(
      name: AppRoutes.editProduct,
      page: () => const AddEditProductScreen(),
    ),
    GetPage(
      name: AppRoutes.cart,
      page: () => const CartScreen(),
    ),
  ];
}
