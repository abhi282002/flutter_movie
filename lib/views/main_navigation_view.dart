import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'dart:ui';
import 'package:mycard/controller/MovieNavController.dart';

class MainNavigationView extends GetView<MovieNavController> {
  final List<IconData> icons = [
    Icons.movie_outlined,
    Icons.confirmation_number_outlined,
    Icons.favorite_border,
    Icons.person_outline,
  ];

  final List<IconData> iconsSelected = [
    Icons.movie,
    Icons.confirmation_number,
    Icons.favorite,
    Icons.person,
  ];

  final List<String> labels = ["Movies", "Bookings", "Favorites", "Profile"];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.black,
      extendBody: true,

      body: Obx(
        () => IndexedStack(
          index: controller.selectedIndex.value,
          children: controller.pages,
        ),
      ),

      bottomNavigationBar: Obx(
        () => Container(
          margin: EdgeInsets.only(left: 16, right: 16, bottom: 20),
          child: ClipRRect(
            borderRadius: BorderRadius.circular(30),
            child: BackdropFilter(
              filter: ImageFilter.blur(sigmaX: 15, sigmaY: 15),
              child: Container(
                height: 75,
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                    colors: [
                      Colors.white.withOpacity(0.2),
                      Colors.white.withOpacity(0.1),
                    ],
                  ),
                  borderRadius: BorderRadius.circular(30),
                  border: Border.all(
                    color: Colors.white.withOpacity(0.3),
                    width: 1.5,
                  ),
                  boxShadow: [
                    BoxShadow(
                      color: Colors.black.withOpacity(0.3),
                      blurRadius: 20,
                      spreadRadius: 5,
                    ),
                  ],
                ),
                child: Padding(
                  padding: EdgeInsets.symmetric(horizontal: 8, vertical: 8),
                  child: Row(
                    mainAxisAlignment: MainAxisAlignment.spaceAround,
                    children: List.generate(4, (index) {
                      bool isSelected = controller.selectedIndex.value == index;

                      return GestureDetector(
                        onTap: () => controller.changeIndex(index),
                        child: AnimatedContainer(
                          duration: Duration(milliseconds: 300),
                          curve: Curves.easeOutCubic,
                          padding: EdgeInsets.symmetric(
                            horizontal: isSelected ? 18 : 12,
                            vertical: 10,
                          ),
                          decoration: BoxDecoration(
                            color: isSelected ? Colors.red : Colors.transparent,
                            borderRadius: BorderRadius.circular(25),
                            boxShadow: isSelected
                                ? [
                                    BoxShadow(
                                      color: Colors.red.withOpacity(0.5),
                                      blurRadius: 12,
                                      spreadRadius: 0,
                                      offset: Offset(0, 4),
                                    ),
                                  ]
                                : null,
                          ),
                          child: Row(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                isSelected
                                    ? iconsSelected[index]
                                    : icons[index],
                                color: isSelected
                                    ? Colors.white
                                    : Colors.white60,
                                size: isSelected ? 26 : 24,
                              ),
                              if (isSelected)
                                AnimatedContainer(
                                  duration: Duration(milliseconds: 300),
                                  width: 8,
                                ),
                              if (isSelected)
                                Text(
                                  labels[index],
                                  style: TextStyle(
                                    color: Colors.white,
                                    fontWeight: FontWeight.bold,
                                    fontSize: 15,
                                  ),
                                ),
                            ],
                          ),
                        ),
                      );
                    }),
                  ),
                ),
              ),
            ),
          ),
        ),
      ),
    );
  }
}
