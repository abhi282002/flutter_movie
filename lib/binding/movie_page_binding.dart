import 'package:get/get.dart';
import 'package:mycard/controller/movie_controller.dart';

class MoviePageBinding extends Bindings {
  @override
  void dependencies() {
    Get.lazyPut<MovieController>(
      () => MovieController(),
    ); // ✅ Better for memory
  }
}
