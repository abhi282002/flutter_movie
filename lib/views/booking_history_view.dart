import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/booking_history_controller.dart';
import 'package:mycard/models/booking_with_movie.dart';

class BookingHistoryPage extends GetView<BookingHistoryController> {
  BookingHistoryPage({super.key});

  Color getStatusColor(String status) {
    return status.toLowerCase() == "confirmed"
        ? const Color(0xFF22D3A5)
        : status.toLowerCase() == "pending"
        ? const Color(0xFFFF4D6A)
        : const Color(0xFFFF4D6A);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Color(0xFF9333EA)),
          );
        }

        if (controller.bookings.isEmpty) {
          return const Center(
            child: Text(
              "No bookings found",
              style: TextStyle(fontSize: 16, color: Colors.white54),
            ),
          );
        }

        return CustomScrollView(
          slivers: [
            SliverAppBar(
              expandedHeight: 80,
              pinned: true,
              backgroundColor: const Color(0xFF0A0A0F),
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  "🎟 Booking History",
                  style: TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                    fontSize: 18,
                  ),
                ),
                centerTitle: false,
                background: Stack(
                  fit: StackFit.expand,
                  children: [
                    Container(
                      decoration: const BoxDecoration(
                        gradient: LinearGradient(
                          colors: [Color(0xFF1E3A8A), Color(0xFF9333EA)],
                          begin: Alignment.topLeft,
                          end: Alignment.bottomRight,
                        ),
                      ),
                    ),
                    Align(
                      alignment: Alignment.bottomCenter,
                      child: Container(
                        height: 60,
                        decoration: const BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [Colors.transparent, Color(0xFF0A0A0F)],
                          ),
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            ),

            /// 🎬 Booking List
            SliverPadding(
              padding: const EdgeInsets.fromLTRB(14, 8, 14, 24),
              sliver: SliverList(
                delegate: SliverChildBuilderDelegate((context, index) {
                  final booking = controller.bookings[index];

                  return Container(
                    margin: const EdgeInsets.only(bottom: 18),
                    decoration: BoxDecoration(
                      borderRadius: BorderRadius.circular(20),
                      // Black gradient base
                      gradient: const LinearGradient(
                        colors: [Color(0xFF1C1C2E), Color(0xFF0F0F1A)],
                        begin: Alignment.topLeft,
                        end: Alignment.bottomRight,
                      ),
                      // Subtle glowing border
                      border: Border.all(
                        color: Colors.white.withOpacity(0.07),
                        width: 1.2,
                      ),
                      boxShadow: [
                        BoxShadow(
                          color: const Color(0xFF9333EA).withOpacity(0.12),
                          blurRadius: 20,
                          spreadRadius: 2,
                          offset: const Offset(0, 6),
                        ),
                        BoxShadow(
                          color: Colors.black.withOpacity(0.6),
                          blurRadius: 12,
                          offset: const Offset(0, 4),
                        ),
                      ],
                    ),
                    child: ClipRRect(
                      borderRadius: BorderRadius.circular(20),
                      child: Stack(
                        children: [
                          // Subtle noise/grain overlay effect via diagonal shimmer
                          Positioned.fill(
                            child: Opacity(
                              opacity: 0.03,
                              child: Container(
                                decoration: const BoxDecoration(
                                  gradient: LinearGradient(
                                    colors: [
                                      Colors.white,
                                      Colors.transparent,
                                      Colors.white,
                                    ],
                                    begin: Alignment.topLeft,
                                    end: Alignment.bottomRight,
                                    stops: [0.0, 0.5, 1.0],
                                  ),
                                ),
                              ),
                            ),
                          ),

                          Padding(
                            padding: const EdgeInsets.all(14),
                            child: Row(
                              crossAxisAlignment: CrossAxisAlignment.start,
                              children: [
                                /// Poster with glow
                                Container(
                                  decoration: BoxDecoration(
                                    borderRadius: BorderRadius.circular(14),
                                    boxShadow: [
                                      BoxShadow(
                                        color: const Color(
                                          0xFF9333EA,
                                        ).withOpacity(0.25),
                                        blurRadius: 16,
                                        spreadRadius: 1,
                                        offset: const Offset(0, 4),
                                      ),
                                    ],
                                  ),
                                  child: ClipRRect(
                                    borderRadius: BorderRadius.circular(14),
                                    child: Stack(
                                      children: [
                                        Image.asset(
                                          'assets${booking.posterUrl}',
                                          width: 90,
                                          height: 130,
                                          fit: BoxFit.cover,
                                        ),
                                        // Gradient fade at bottom of poster
                                        Positioned(
                                          bottom: 0,
                                          left: 0,
                                          right: 0,
                                          height: 40,
                                          child: Container(
                                            decoration: const BoxDecoration(
                                              gradient: LinearGradient(
                                                begin: Alignment.topCenter,
                                                end: Alignment.bottomCenter,
                                                colors: [
                                                  Colors.transparent,
                                                  Colors.black54,
                                                ],
                                              ),
                                            ),
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                ),

                                const SizedBox(width: 14),

                                /// Details
                                Expanded(
                                  child: Column(
                                    crossAxisAlignment:
                                        CrossAxisAlignment.start,
                                    children: [
                                      Text(
                                        booking.movieTitle,
                                        style: const TextStyle(
                                          fontSize: 16,
                                          fontWeight: FontWeight.bold,
                                          color: Colors.white,
                                          letterSpacing: 0.3,
                                        ),
                                      ),
                                      const SizedBox(height: 6),
                                      Text(
                                        "🎭 ${booking.genre}  |  ⭐ ${booking.rating}",
                                        style: TextStyle(
                                          color: Colors.white.withOpacity(0.6),
                                          fontSize: 13,
                                        ),
                                      ),
                                      const SizedBox(height: 5),

                                      // Divider
                                      Container(
                                        height: 1,
                                        margin: const EdgeInsets.symmetric(
                                          vertical: 6,
                                        ),
                                        decoration: BoxDecoration(
                                          gradient: LinearGradient(
                                            colors: [
                                              Colors.white.withOpacity(0.1),
                                              Colors.transparent,
                                            ],
                                          ),
                                        ),
                                      ),

                                      _infoRow(
                                        icon: "📅",
                                        label: booking.bookingDate
                                            .toLocal()
                                            .toString()
                                            .split(' ')[0],
                                      ),
                                      const SizedBox(height: 4),
                                      _infoRow(
                                        icon: "🎟",
                                        label: "Seats: ${booking.seatNumbers}",
                                      ),
                                      const SizedBox(height: 4),
                                      _infoRow(
                                        icon: "💰",
                                        label: "₹${booking.totalAmount}",
                                        isBold: true,
                                        color: Colors.white,
                                      ),
                                      const SizedBox(height: 10),

                                      /// Status Badge
                                      Container(
                                        padding: const EdgeInsets.symmetric(
                                          horizontal: 12,
                                          vertical: 5,
                                        ),
                                        decoration: BoxDecoration(
                                          color: getStatusColor(
                                            booking.bookingStatus,
                                          ).withOpacity(0.12),
                                          borderRadius: BorderRadius.circular(
                                            30,
                                          ),
                                          border: Border.all(
                                            color: getStatusColor(
                                              booking.bookingStatus,
                                            ).withOpacity(0.35),
                                            width: 1,
                                          ),
                                        ),
                                        child: Row(
                                          mainAxisSize: MainAxisSize.min,
                                          spacing: 6,
                                          children: [
                                            _statusBadge(booking.bookingStatus),
                                            const SizedBox(width: 6),
                                          ],
                                        ),
                                      ),

                                      const SizedBox(height: 10),
                                      _bookingActionButton(context, booking),
                                    ],
                                  ),
                                ),
                              ],
                            ),
                          ),
                        ],
                      ),
                    ),
                  );
                }, childCount: controller.bookings.length),
              ),
            ),
          ],
        );
      }),
    );
  }

  Widget _bookingActionButton(BuildContext context, booking) {
    final status = booking.bookingStatus.toLowerCase();

    if (status == "confirmed") {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _showCancelDialog(context, booking),
          style: ElevatedButton.styleFrom(
            backgroundColor: getStatusColor(status),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Text(
            "Cancel Booking",
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
        ),
      );
    }

    if (status == "pending") {
      return SizedBox(
        width: double.infinity,
        child: ElevatedButton(
          onPressed: () => _showPaymentDialog(context, booking),
          style: ElevatedButton.styleFrom(
            backgroundColor: getStatusColor(status),
            elevation: 0,
            padding: const EdgeInsets.symmetric(vertical: 12),
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(30),
            ),
          ),
          child: const Text(
            "Confirm Payment",
            style: TextStyle(fontWeight: FontWeight.bold, letterSpacing: 0.5),
          ),
        ),
      );
    }

    return const SizedBox(); // hide for other states
  }

  void _showCancelDialog(BuildContext context, BookingWithMovie booking) {
    Get.dialog(
      Dialog(
        backgroundColor: const Color(0xFF1C1C2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(
                Icons.warning_amber_rounded,
                color: Colors.redAccent,
                size: 40,
              ),
              const SizedBox(height: 15),
              const Text(
                "Cancel Booking?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              const Text(
                "Are you sure you want to cancel this booking?",
                textAlign: TextAlign.center,
                style: TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: const Text(
                        "No",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.cancelBooking(booking.bookingId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: Colors.redAccent,
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Yes"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  void _showPaymentDialog(BuildContext context, BookingWithMovie booking) {
    Get.dialog(
      Dialog(
        backgroundColor: const Color(0xFF1C1C2E),
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
        child: Padding(
          padding: const EdgeInsets.all(20),
          child: Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              const Icon(Icons.payment, color: Color(0xFF22D3A5), size: 40),
              const SizedBox(height: 15),
              const Text(
                "Confirm Payment?",
                style: TextStyle(
                  color: Colors.white,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 10),
              Text(
                "Pay ₹${booking.totalAmount} to confirm your booking.",
                textAlign: TextAlign.center,
                style: const TextStyle(color: Colors.white54),
              ),
              const SizedBox(height: 20),
              Row(
                children: [
                  Expanded(
                    child: TextButton(
                      onPressed: () => Get.back(),
                      child: const Text(
                        "Cancel",
                        style: TextStyle(color: Colors.white70),
                      ),
                    ),
                  ),
                  Expanded(
                    child: ElevatedButton(
                      onPressed: () {
                        Get.back();
                        controller.confirmPayment(booking.bookingId);
                      },
                      style: ElevatedButton.styleFrom(
                        backgroundColor: const Color(0xFF22D3A5),
                        shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(30),
                        ),
                      ),
                      child: const Text("Pay Now"),
                    ),
                  ),
                ],
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _statusBadge(String status) {
    return Row(
      mainAxisSize: MainAxisSize.min,
      children: [
        Container(
          width: 6,
          height: 6,
          decoration: BoxDecoration(
            shape: BoxShape.circle,
            color: getStatusColor(status),
          ),
        ),
        const SizedBox(width: 6),
        Text(
          status.toUpperCase(),
          style: TextStyle(
            color: getStatusColor(status),
            fontWeight: FontWeight.bold,
            fontSize: 11,
            letterSpacing: 1,
          ),
        ),
      ],
    );
  }

  Widget _infoRow({
    required String icon,
    required String label,
    bool isBold = false,
    Color? color,
  }) {
    return Row(
      children: [
        Text(icon, style: const TextStyle(fontSize: 13)),
        const SizedBox(width: 5),
        Text(
          label,
          style: TextStyle(
            color: color ?? Colors.white.withOpacity(0.55),
            fontSize: 13,
            fontWeight: isBold ? FontWeight.w600 : FontWeight.normal,
          ),
        ),
      ],
    );
  }
}
