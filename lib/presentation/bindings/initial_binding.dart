import 'package:get/get.dart';
import '../../data/repositories/cart_repository_impl.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../services/database/database_service.dart';
import '../controllers/cart_controller.dart';
import '../controllers/product_controller.dart';

class InitialBinding extends Bindings {
  @override
  void dependencies() async {
    // Initializing Services
    // Note: Database initialization is async, so better done in main() or splash
    // but we can register the instances here.
    
    final dbService = DatabaseService.instance;
    // We assume dbService.initialize() is called in Splash Screen

    // Repositories
    Get.lazyPut(() => ProductRepositoryImpl(databaseService: dbService), fenix: true);
    Get.lazyPut(() => CartRepositoryImpl(databaseService: dbService), fenix: true);

    // Controllers
    Get.lazyPut(() => ProductController(Get.find<ProductRepositoryImpl>()), fenix: true);
    Get.lazyPut(() => CartController(Get.find<CartRepositoryImpl>()), fenix: true);
  }
}
