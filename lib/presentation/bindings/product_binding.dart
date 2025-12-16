import 'package:get/get.dart';
import '../../data/repositories/product_repository_impl.dart';
import '../../services/database/database_service.dart';
import '../controllers/product_controller.dart';

class ProductBinding extends Bindings {
  @override
  void dependencies() {
    // Inject DatabaseService (Already Singleton, but good to be explicit here or in initial binding)
    // Get.put(DatabaseService.instance);

    // Inject Repository
    Get.lazyPut<ProductRepositoryImpl>(
      () => ProductRepositoryImpl(databaseService: DatabaseService.instance),
    );

    // Inject Controller
    Get.lazyPut<ProductController>(
      () => ProductController(Get.find<ProductRepositoryImpl>()),
    );
  }
}
