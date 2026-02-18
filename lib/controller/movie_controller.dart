import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/slot_controller.dart';
import 'package:mycard/models/movie_model.dart';
import 'package:mycard/services/Api_service.dart';
import 'package:mycard/views/movie_details_view.dart';
import 'package:mycard/views/slot_details_view.dart';

class MovieController extends GetxController {
  // Observable variables
  final _apiService = ApiService();

  var moviesList = [].obs;
  var isLoading = false.obs;
  var currentIndex = 0.obs;
  var searchQuery = ''.obs;
  var filteredMovies = [].obs;

  // Text editing controller for search
  final searchController = TextEditingController();

  // Page controller for sliding
  late PageController pageController;

  @override
  void onInit() {
    super.onInit();

    loadMovies();

    // Initialize page controller
    pageController = PageController(viewportFraction: 0.35, initialPage: 0);

    // Listen to page changes
    pageController.addListener(() {
      int next = pageController.page!.round();
      if (currentIndex.value != next) {
        currentIndex.value = next;
      }
      print('Page changed');
      print(pageController.page!.round());
      print('Next index: $next');
      print('Current index: $currentIndex');
    });
  }

  @override
  void onClose() {
    pageController.dispose();
    searchController.dispose();
    super.onClose();
  }

  // Load movies from JSON
  Future<void> loadMovies() async {
    isLoading.value = true;

    final movies = await _apiService.getAllMovies();

    print('Movie $movies');

    moviesList.value = movies;
    filteredMovies.value = movies;

    isLoading.value = false;
  }

  // Search functionality
  void searchMovies(String query) {
    searchQuery.value = query;

    if (query.isEmpty) {
      filteredMovies.value = moviesList;
    } else {
      filteredMovies.value = moviesList.where((movie) {
        return movie.title.toLowerCase().contains(query.toLowerCase()) ||
            movie.genre.toLowerCase().contains(query.toLowerCase());
      }).toList();
    }
  }

  // Clear search
  void clearSearch() {
    searchController.clear();
    searchQuery.value = '';
    filteredMovies.value = moviesList;
  }

  // Navigate to movie detail
  void goToMovieDetail(Movie movie) {
    Get.to(() => MovieDetailPage(movie: movie));
  }

  void goToSlotsDetails(int movieId) {
    print('Movie ID: $movieId');
    final slotController = Get.put(SlotController());

    slotController.loadSlots(movieId);
    Get.to(() => SlotDetailsView());
  }

  // Get current movie for background
  Movie? get currentMovie {
    if (filteredMovies.isEmpty) return null;
    return filteredMovies[currentIndex.value];
  }
}
