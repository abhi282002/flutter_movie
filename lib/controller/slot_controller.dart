import 'package:get/get.dart';
import 'package:mycard/controller/booking_controller.dart';
import 'package:mycard/models/slot_model.dart';
import 'package:mycard/routes/app_routes.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/storage/storage_services.dart';
import 'package:mycard/views/booking_details_view.dart';

class SlotController extends GetxController {
  final _apiService = ApiService();
  final _storage = StorageService();

  RxBool isLoading = false.obs;

  RxInt movieId = 0.obs;

  RxMap<String, List<SlotModel>> slots = <String, List<SlotModel>>{}.obs;

  RxList<String> availableDates = <String>[].obs;
  RxString selectedDate = ''.obs;

  RxInt? selectedHallId = RxInt(-1);
  RxString selectedTime = ''.obs;

  @override
  void onInit() {
    super.onInit();
    if (!_storage.isLoggedIn()) {
      Get.toNamed(AppRoutes.SIGN_IN);
      //clear all the controller
      Get.deleteAll();
    }
  }

  Future<void> loadSlots(int movieId) async {
    try {
      isLoading.value = true;

      this.movieId.value = movieId;

      final response = await _apiService.getSlots(movieId);

      print('response: $response');

      slots.value = response;

      availableDates.value = response.keys.toList()
        ..sort((a, b) => DateTime.parse(a).compareTo(DateTime.parse(b)));

      if (availableDates.isNotEmpty) {
        selectedDate.value = availableDates.first;
      }
    } finally {
      isLoading.value = false;
    }
  }

  void goToBooking() {
    final bookingController = Get.put<BookingController>(BookingController());
    print('selectedDate: $selectedDate');
    bookingController.initializeData(
      movieId.value,
      selectedDate.value,
      selectedTime.value,
      selectedHallId!.value,
    );
    Get.to(() => BookingView());
  }

  List<SlotModel> get selectedDateHalls {
    return slots[selectedDate.value] ?? [];
  }
}
