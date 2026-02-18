import 'dart:convert';
import 'package:get/get.dart';
import 'package:http/http.dart' as http;
import 'package:mycard/controller/booking_controller.dart';
import 'package:mycard/models/booking_with_movie.dart';
import 'package:mycard/routes/app_routes.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/storage/storage_services.dart';
import 'package:mycard/views/payment_view.dart';

class BookingHistoryController extends GetxController {
  final _api = ApiService();
  final _storage = StorageService();
  var bookings = <BookingWithMovie>[].obs;
  var isLoading = false.obs;
  var page = 1.obs;
  var total = 0.obs;
  var limit = 10;

  @override
  void onInit() {
    if (!_storage.isLoggedIn()) {
      Get.offAllNamed(AppRoutes.SIGN_IN);
      //clear all the controller
      Get.deleteAll();
    }
    getHistory();
    super.onInit();
  }

  Future<void> getHistory() async {
    try {
      isLoading.value = true;

      final response = await _api.getBookingHistory();

      bookings.value = response;

      // total.value = data['pagination']['total'];
    } catch (e) {
      print("Error fetching bookings: $e");
    } finally {
      isLoading.value = false;
    }
  }

  Future<void> cancelBooking(String bookingId) async {
    try {
      isLoading.value = true;

      final response = await _api.cancelBooking(bookingId);

      if (response.success == true) {
        await refresh();
      }

      isLoading.value = false;
    } catch (e) {
      print("Error cancelling booking: $e");
    }
  }

  Future<void> confirmPayment(String bookingId) async {
    try {
      final BookingController bookingController = Get.put<BookingController>(
        BookingController(),
      );

      isLoading.value = true;

      // final response = await _api.confirmPaymentTicket(bookingId.toString());

      bookingController.selectedBookingId.value = bookingId.toString();

      bookingController.getSingleBooking(bookingId.toString());

      Get.to(() => PaymentView());

      isLoading.value = false;
    } catch (e) {
      print("Error confirming payment: $e");
    }
  }

  Future<void> refresh() async {
    page.value = 1;
    getHistory();
  }

  void nextPage() {
    if (page.value * limit < total.value) {
      page.value++;
      getHistory();
    }
  }

  void previousPage() {
    if (page.value > 1) {
      page.value--;
      getHistory();
    }
  }
}
