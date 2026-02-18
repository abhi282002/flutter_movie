import 'dart:async';

import 'package:get/get.dart';
import 'package:mycard/routes/app_routes.dart';

class Welcomecontroller extends GetxController {
  @override
  void onInit() {
    super.onInit();
    print('welcome');

    Timer(Duration(seconds: 5), () => Get.offAllNamed(AppRoutes.MAIN));
  }
}
