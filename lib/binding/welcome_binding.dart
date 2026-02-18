import 'package:get/get.dart';
import 'package:mycard/controller/WelcomeController.dart';

class WelcomeBinding extends Bindings {
  @override
  void dependencies() {
    Get.put<Welcomecontroller>(Welcomecontroller());
  }
}
