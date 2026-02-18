import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controller/booking_controller.dart';
import '../models/seat_model.dart';

class BookingView extends GetView<BookingController> {
  BookingView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [
          SafeArea(
            child: Column(
              children: [
                _buildTopBar(),
                const SizedBox(height: 20),
                _buildScreenIndicator(),
                const SizedBox(height: 30),
                Expanded(child: _buildSeatSections()),
                const SizedBox(height: 90),
              ],
            ),
          ),
          _buildPayButton(),
        ],
      ),
    );
  }

  // ================= TOP BAR =================

  Widget _buildTopBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 15),
      child: Row(
        children: [
          IconButton(
            icon: const Icon(Icons.arrow_back, color: Colors.white),
            onPressed: () => Get.back(),
          ),
          const Text(
            "Select Seats",
            style: TextStyle(
              color: Colors.white,
              fontSize: 18,
              fontWeight: FontWeight.bold,
            ),
          ),
        ],
      ),
    );
  }

  // ================= SCREEN INDICATOR =================

  Widget _buildScreenIndicator() {
    return Column(
      children: [
        Container(
          width: 250,
          height: 30,
          decoration: BoxDecoration(
            borderRadius: BorderRadius.circular(100),
            gradient: const LinearGradient(
              colors: [Colors.grey, Colors.white24],
            ),
          ),
        ),
        const SizedBox(height: 8),
        const Text("SCREEN THIS WAY", style: TextStyle(color: Colors.white54)),
      ],
    );
  }

  // ================= SEAT SECTIONS =================

  Widget _buildSeatSections() {
    return Obx(() {
      return SingleChildScrollView(
        child: Column(
          children: [
            _buildSection("VIP", SeatType.vip),
            _buildSection("Premium", SeatType.premium),
            _buildSection("Regular", SeatType.regular),
          ],
        ),
      );
    });
  }

  Widget _buildSection(String title, SeatType type) {
    final sectionSeats = controller.seats.where((s) => s.type == type).toList();

    if (sectionSeats.isEmpty) return const SizedBox();

    return Padding(
      padding: const EdgeInsets.symmetric(vertical: 15),
      child: Column(
        children: [
          Text(
            "$title  ₹${controller.seatPrices[type]}",
            style: const TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
          const SizedBox(height: 15),
          Wrap(
            spacing: 12,
            runSpacing: 12,
            children: sectionSeats.map((seat) {
              final isDisabled = seat.isBooked;

              return GestureDetector(
                onTap: isDisabled ? null : () => controller.toggleSeat(seat),

                child: Container(
                  width: 38,
                  height: 38,
                  alignment: Alignment.center,
                  decoration: BoxDecoration(
                    color: seat.isBooked
                        ? Colors.grey
                        : seat.isSelected
                        ? Colors.red
                        : Colors.white12,
                    borderRadius: BorderRadius.circular(6),
                    border: Border.all(
                      color: isDisabled
                          ? Colors.grey
                          : seat.isSelected
                          ? Colors.red
                          : Colors.white24,
                    ),
                  ),
                  child: Text(
                    seat.id,
                    style: const TextStyle(color: Colors.white, fontSize: 10),
                  ),
                ),
              );
            }).toList(),
          ),
        ],
      ),
    );
  }

  // ================= PAY BUTTON =================

  Widget _buildPayButton() {
    return Obx(() {
      return Positioned(
        bottom: 20,
        left: 20,
        right: 20,
        child: ElevatedButton(
          onPressed: controller.selectedSeats.isEmpty
              ? null
              : () {
                  controller.bookedMovie();
                },
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.symmetric(vertical: 16),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            "Pay ₹${controller.totalPrice}",
            style: const TextStyle(
              fontSize: 18,
              fontWeight: FontWeight.bold,
              color: Colors.white,
            ),
          ),
        ),
      );
    });
  }
}
