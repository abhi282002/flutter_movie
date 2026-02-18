import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/auth_controller.dart';
import 'package:mycard/routes/app_routes.dart';

class AuthMiddleware extends GetMiddleware {
  @override
  int? get priority => 1;

  @override
  RouteSettings? redirect(String? route) {
    final authController = Get.find<AuthController>();

    // If user is not authenticated and trying to access protected routes
    if (!authController.isAuthenticated &&
        route != AppRoutes.SIGN_IN &&
        route != AppRoutes.SIGN_UP &&
        route != AppRoutes.WELCOME &&
        route != AppRoutes.MAIN) {
      return const RouteSettings(name: AppRoutes.SIGN_IN);
    }

    // If user is authenticated and trying to access auth routes
    if (authController.isAuthenticated &&
        (route == AppRoutes.SIGN_IN || route == AppRoutes.SIGN_UP)) {
      return const RouteSettings(name: AppRoutes.MAIN);
    }

    return null;
  }
}
