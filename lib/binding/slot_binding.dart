import 'package:get/get.dart';
import 'package:mycard/controller/slot_controller.dart';

class SlotBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut(() => SlotController());
  }
}
