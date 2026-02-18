import 'package:get/get.dart';
import 'package:mycard/controller/auth_controller.dart';

class AuthBinding extends Bindings {
  @override
  void dependencies() {
    // Initialize AuthController as a singleton
    Get.lazyPut<AuthController>(() => AuthController(), fenix: true);
  }
}
