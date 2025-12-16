import 'package:get/get.dart';
import '../controllers/cart_controller.dart';
// import '../controllers/home_controller.dart'; 
import '../controllers/product_controller.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';

class HomeBinding extends Bindings {
  @override
  void dependencies() {
    // Ensuring repositories are found (registered in InitialBinding)
    // but good to keep dependencies clean
    
    // Controllers for Home tabs
    Get.lazyPut<ProductController>(
      () => ProductController(Get.find<ProductRepositoryImpl>()),
      fenix: true,
    );
    
    Get.lazyPut<CartController>(
      () => CartController(Get.find<CartRepositoryImpl>()),
      fenix: true,
    );
    
    // If we had a specific HomeController
    // Get.lazyPut(() => HomeController());
  }
}
