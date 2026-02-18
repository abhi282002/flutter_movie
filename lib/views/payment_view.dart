import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/routes/app_routes.dart';
import '../controller/booking_controller.dart';

class PaymentView extends GetView<BookingController> {
  PaymentView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      appBar: AppBar(
        backgroundColor: Colors.black,
        elevation: 0,
        title: const Text("Payment", style: TextStyle(color: Colors.white)),
        iconTheme: const IconThemeData(color: Colors.white),
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            _buildSummaryCard(),
            const SizedBox(height: 30),
            _buildFakeCardForm(),
            const SizedBox(height: 40),
            _buildPayButton(),
          ],
        ),
      ),
    );
  }

  // ================= SUMMARY =================

  Widget _buildSummaryCard() {
    return Obx(() {
      return Container(
        padding: const EdgeInsets.all(20),
        decoration: BoxDecoration(
          color: Colors.grey.shade900,
          borderRadius: BorderRadius.circular(20),
          border: Border.all(color: Colors.grey.shade800),
        ),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            const Text(
              "Booking Summary",
              style: TextStyle(
                color: Colors.white,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            Text(
              "Seats: ${controller.selectedSeats.isEmpty ? controller.pendingSelectedSeats : controller.selectedSeats.map((e) => e.id).join(', ')}",
              style: const TextStyle(color: Colors.white70),
            ),
            const SizedBox(height: 10),
            Text(
              "Total: ₹${controller.totalPrice == 0 ? controller.pendingTotalPrice : controller.totalPrice}",
              style: const TextStyle(
                color: Colors.red,
                fontSize: 18,
                fontWeight: FontWeight.bold,
              ),
            ),
          ],
        ),
      );
    });
  }

  // ================= FAKE CARD FORM =================

  Widget _buildFakeCardForm() {
    return Column(
      children: [
        _buildTextField("Card Number"),
        const SizedBox(height: 15),
        _buildTextField("Card Holder Name"),
        const SizedBox(height: 15),
        Row(
          children: [
            Expanded(child: _buildTextField("MM/YY")),
            const SizedBox(width: 15),
            Expanded(child: _buildTextField("CVV")),
          ],
        ),
      ],
    );
  }

  Widget _buildTextField(String hint) {
    return TextField(
      style: const TextStyle(color: Colors.white),
      decoration: InputDecoration(
        hintText: hint,
        hintStyle: const TextStyle(color: Colors.white54),
        filled: true,
        fillColor: Colors.grey.shade900,
        border: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade800),
        ),
        enabledBorder: OutlineInputBorder(
          borderRadius: BorderRadius.circular(15),
          borderSide: BorderSide(color: Colors.grey.shade800),
        ),
      ),
    );
  }

  // ================= PAY BUTTON =================

  Widget _buildPayButton() {
    return Obx(() {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed:
              controller.selectedSeats.isEmpty &&
                  controller.pendingSelectedSeats.isEmpty
              ? null
              : () => _fakePayment(controller),
          style: ElevatedButton.styleFrom(
            backgroundColor: Colors.red,
            padding: const EdgeInsets.symmetric(vertical: 18),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: Text(
            "Pay ₹${controller.totalPrice == 0 ? controller.pendingTotalPrice : controller.totalPrice}",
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

  // ================= FAKE PROCESS =================

  void _fakePayment(BookingController controller) async {
    Get.dialog(
      const Center(child: CircularProgressIndicator(color: Colors.red)),
      barrierDismissible: false,
    );

    controller.confirmPayment();
    Get.back(); // remove loader

    Get.offAll(() => const PaymentSuccessView());

    Future.delayed(const Duration(seconds: 2), () {
      Get.offAllNamed(AppRoutes.MAIN);
    });
  }
}

class PaymentSuccessView extends StatelessWidget {
  const PaymentSuccessView({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      body: Center(
        child: Column(
          mainAxisAlignment: MainAxisAlignment.center,
          children: [
            const Icon(Icons.check_circle, color: Colors.green, size: 100),
            const SizedBox(height: 20),
            const Text(
              "Payment Successful!",
              style: TextStyle(
                color: Colors.white,
                fontSize: 22,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 15),
            ElevatedButton(
              onPressed: () {
                Get.offAllNamed(AppRoutes.MAIN);
              },
              style: ElevatedButton.styleFrom(backgroundColor: Colors.red),
              child: const Text(
                "Go Home",
                style: TextStyle(color: Colors.white),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
