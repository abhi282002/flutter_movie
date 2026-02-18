import 'package:get/get.dart';
import 'package:mycard/controller/MovieNavController.dart';
import 'package:mycard/controller/booking_history_controller.dart';
import 'package:mycard/controller/movie_controller.dart';

class MainNavigationBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MovieNavController>(() => MovieNavController());

    Get.lazyPut<MovieController>(() => MovieController());

    Get.lazyPut<BookingHistoryController>(() => BookingHistoryController());

    // Get.lazyPut<BookingController>(() => BookingController());
  }
}
