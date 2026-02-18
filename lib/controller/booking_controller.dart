import 'dart:ffi';

import 'package:get/get.dart';
import 'package:mycard/controller/movie_controller.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/views/payment_view.dart';
import '../models/seat_model.dart';

class BookingController extends GetxController {
  final _apiService = ApiService();
  RxList<Seat> seats = <Seat>[].obs;

  RxString selectedBookingId = ''.obs;

  RxString pendingTotalPrice = RxString('');

  RxString pendingSelectedSeats = ''.obs;

  RxInt seatCount = RxInt(0);

  RxInt movie_id = RxInt(0);

  final movieController = Get.find<MovieController>();

  RxList<String> disabledSeats = <String>[].obs;

  RxString selectedDate = ''.obs;

  RxString selectedTime = ''.obs;

  RxInt selectedHallId = RxInt(-1);

  RxList<Seat> selectedSeats = <Seat>[].obs;

  final Map<SeatType, int> seatPrices = {
    SeatType.vip: 300,
    SeatType.premium: 200,
    SeatType.regular: 150,
  };

  @override
  void onInit() {
    super.onInit();
  }

  Future<void> initializeData(
    int movie_id,
    String date,
    String time,
    int hallId,
  ) async {
    this.movie_id.value = movie_id;
    selectedDate.value = date;
    selectedTime.value = time;
    selectedHallId.value = hallId;

    int slot_time_id = time == '10:00'
        ? 1
        : time == '14:00'
        ? 2
        : 3;

    final res = await _apiService.getBookedSeats(
      movie_id,
      hallId,
      date,
      slot_time_id,
    );

    disabledSeats.value = res
        .map((e) => e.seatNumbers.join(','))
        .toList()
        .cast<String>();

    generateSeats();
  }

  Future<void> bookedMovie() async {
    int slot_time_id = selectedTime == '10:00'
        ? 1
        : selectedTime == '14:00'
        ? 2
        : 3;
    print('selectedDate: $selectedDate');
    print('selectedTime: $selectedTime');
    print('selectedHallId: $selectedHallId');
    final res = await _apiService.bookTicket(
      movie_id.value,
      selectedHallId.value,
      slot_time_id,
      selectedDate.value,
      selectedSeats.map((e) => e.id).join(','),
      selectedSeats.length,
      totalPrice,
    );

    selectedBookingId.value = res.booking_id.toString();

    Get.to(() => PaymentView());
  }

  void clearData() {
    selectedDate.value = '';
    selectedTime.value = '';
    selectedHallId.value = -1;
    selectedSeats.clear();
  }

  void generateSeats() {
    List<Seat> generated = [];

    // VIP Row A
    for (int i = 1; i <= 6; i++) {
      generated.add(Seat(id: "A$i", type: SeatType.vip));
    }

    // Premium Row B
    for (int i = 1; i <= 8; i++) {
      generated.add(Seat(id: "B$i", type: SeatType.premium));
    }

    // Regular Row C
    for (int i = 1; i <= 10; i++) {
      generated.add(Seat(id: "C$i", type: SeatType.regular));
    }

    for (var seat in generated) {
      // print(disabledSeats.join(',').split(','));
      // print('seat: ${seat.id}');
      if (disabledSeats.join(',').split(',').contains(seat.id)) {
        print('disabled seat: ${seat.id}');
        seat.isSelected = true;
        seat.isBooked = true;
      }
    }

    seats.value = generated;
  }

  void toggleSeat(Seat seat) {
    if (seat.isBooked) return;

    seat.isSelected = !seat.isSelected;

    if (seat.isSelected) {
      selectedSeats.add(seat);
    } else {
      selectedSeats.remove(seat);
    }

    seats.refresh();
  }

  void confirmPayment() async {
    print("BookingId: ${selectedBookingId.value}");
    final res = await _apiService.confirmPaymentTicket(selectedBookingId.value);
    if (res) {
      Get.snackbar('Payment Successful', 'Welcome back!');
    }
  }

  void getSingleBooking(String bookingId) async {
    final res = await _apiService.getSingleBooking(bookingId);
    if (res != null) {
      pendingSelectedSeats.value = res.seatNumbers;
      print('pendingSelectedSeats: $pendingSelectedSeats');

      pendingTotalPrice.value = res.totalAmount;
      print('pendingTotalPrice: $pendingTotalPrice');
    }
  }

  int get totalPrice {
    int total = 0;
    for (var seat in selectedSeats) {
      total += seatPrices[seat.type]!;
    }
    return total;
  }
}
