import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/slot_controller.dart';
import 'package:mycard/models/slot_model.dart';
import 'package:mycard/controller/movie_controller.dart';

class SlotDetailsView extends GetView<SlotController> {
  const SlotDetailsView({super.key});

  @override
  Widget build(BuildContext context) {
    final movieController = Get.find<MovieController>();
    final movie = movieController.currentMovie;

    return Scaffold(
      backgroundColor: Colors.black,
      body: Stack(
        children: [_buildBackground(movie?.poster_url), _buildContent()],
      ),
    );
  }

  // ================= BACKGROUND =================

  Widget _buildBackground(String? posterUrl) {
    if (posterUrl == null) {
      return Container(color: Colors.black);
    }

    return SizedBox.expand(
      child: Stack(
        fit: StackFit.expand,
        children: [
          Image.asset('assets$posterUrl', fit: BoxFit.cover),

          // Blur
          BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 20, sigmaY: 20),
            child: Container(color: Colors.black.withOpacity(0.6)),
          ),

          // Gradient overlay
          Container(
            decoration: BoxDecoration(
              gradient: LinearGradient(
                begin: Alignment.topCenter,
                end: Alignment.bottomCenter,
                colors: [
                  Colors.black.withOpacity(0.4),
                  Colors.black.withOpacity(0.85),
                ],
              ),
            ),
          ),
        ],
      ),
    );
  }

  // ================= MAIN CONTENT =================

  Widget _buildContent() {
    return SafeArea(
      child: Obx(() {
        if (controller.isLoading.value) {
          return const Center(
            child: CircularProgressIndicator(color: Colors.red),
          );
        }

        return SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              _buildTopBar(),
              const SizedBox(height: 15),
              _buildDateStrip(),
              const SizedBox(height: 25),
              _buildHallList(),
              const SizedBox(height: 40),
            ],
          ),
        );
      }),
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
          const SizedBox(width: 5),
          const Text(
            "Select Show",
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

  // ================= DATE STRIP =================

  Widget _buildDateStrip() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Padding(
          padding: EdgeInsets.symmetric(horizontal: 15),
          child: Text(
            "Select Date",
            style: TextStyle(
              color: Colors.white,
              fontSize: 16,
              fontWeight: FontWeight.bold,
            ),
          ),
        ),
        const SizedBox(height: 15),
        SizedBox(
          height: 85,
          child: ListView.builder(
            scrollDirection: Axis.horizontal,
            itemCount: controller.availableDates.length,
            itemBuilder: (context, index) {
              final date = controller.availableDates[index];
              final parsed = DateTime.parse(date);
              final isSelected = controller.selectedDate.value == date;

              return GestureDetector(
                onTap: () {
                  controller.selectedDate.value = date;
                  controller.selectedHallId?.value = -1;
                  controller.selectedTime.value = '';
                },
                child: AnimatedContainer(
                  duration: const Duration(milliseconds: 300),
                  width: 75,
                  margin: const EdgeInsets.symmetric(horizontal: 8),
                  decoration: BoxDecoration(
                    color: isSelected ? Colors.red : Colors.grey.shade900,
                    borderRadius: BorderRadius.circular(18),
                    border: Border.all(
                      color: isSelected ? Colors.red : Colors.grey.shade800,
                    ),
                  ),
                  child: Column(
                    mainAxisAlignment: MainAxisAlignment.center,
                    children: [
                      Text(
                        _weekday(parsed),
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                      const SizedBox(height: 5),
                      Text(
                        parsed.day.toString(),
                        style: const TextStyle(
                          color: Colors.white,
                          fontSize: 22,
                          fontWeight: FontWeight.bold,
                        ),
                      ),
                      Text(
                        _month(parsed),
                        style: TextStyle(
                          color: isSelected ? Colors.white : Colors.white54,
                          fontSize: 12,
                        ),
                      ),
                    ],
                  ),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  // ================= HALL LIST =================

  Widget _buildHallList() {
    final halls = controller.selectedDateHalls;

    if (halls.isEmpty) {
      return const Center(
        child: Padding(
          padding: EdgeInsets.all(20),
          child: Text(
            "No shows available",
            style: TextStyle(color: Colors.white70),
          ),
        ),
      );
    }

    return Column(
      children: halls.map((hall) {
        return Container(
          margin: const EdgeInsets.symmetric(horizontal: 15, vertical: 10),
          padding: const EdgeInsets.all(18),
          decoration: BoxDecoration(
            color: Colors.grey.shade900,
            borderRadius: BorderRadius.circular(18),
            border: Border.all(color: Colors.grey.shade800),
          ),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                hall.hall_name ?? '',
                style: const TextStyle(
                  color: Colors.white,
                  fontSize: 16,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 15),
              _buildShowtimes(hall),
            ],
          ),
        );
      }).toList(),
    );
  }

  // ================= SHOWTIMES =================

  Widget _buildShowtimes(SlotModel hall) {
    return Wrap(
      spacing: 20,
      runSpacing: 20,
      children: hall.showtimes!.map((show) {
        if (show.hour == null || show.label == null) {
          return const SizedBox();
        }

        final timeLabel = "${show.hour}:00";

        final isSelected =
            controller.selectedHallId?.value == hall.hall_id &&
            controller.selectedTime.value == timeLabel;

        return Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              show.label!.split(' ')[0], // Morning / Afternoon
              style: const TextStyle(
                color: Colors.white70,
                fontSize: 13,
                fontWeight: FontWeight.w600,
              ),
            ),
            const SizedBox(height: 8),
            GestureDetector(
              onTap: () {
                controller.selectedHallId?.value = hall.hall_id!;
                controller.selectedTime.value = timeLabel;
                controller.goToBooking();
              },
              child: AnimatedContainer(
                duration: const Duration(milliseconds: 250),
                padding: const EdgeInsets.symmetric(
                  horizontal: 18,
                  vertical: 10,
                ),
                decoration: BoxDecoration(
                  color: isSelected ? Colors.red : Colors.black,
                  borderRadius: BorderRadius.circular(10),
                  border: Border.all(
                    color: isSelected ? Colors.red : Colors.grey.shade700,
                  ),
                ),
                child: Text(
                  timeLabel,
                  style: TextStyle(
                    color: isSelected ? Colors.white : Colors.white70,
                  ),
                ),
              ),
            ),
          ],
        );
      }).toList(),
    );
  }
}

// ================= Helpers =================

String _weekday(DateTime d) {
  const days = ['Mon', 'Tue', 'Wed', 'Thu', 'Fri', 'Sat', 'Sun'];
  return days[d.weekday - 1];
}

String _month(DateTime d) {
  const months = [
    'Jan',
    'Feb',
    'Mar',
    'Apr',
    'May',
    'Jun',
    'Jul',
    'Aug',
    'Sep',
    'Oct',
    'Nov',
    'Dec',
  ];
  return months[d.month - 1];
}
