import 'package:flutter/material.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/movie_controller.dart';
import 'package:mycard/models/movie_model.dart';

class FavoriteMovieView extends StatelessWidget {
  FavoriteMovieView({super.key});

  final MovieController controller = Get.put(MovieController());

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: const Color(0xFF0A0A0F),
      body: Obx(() {
        return CustomScrollView(
          slivers: [
            /// 🔥 Sliver Gradient Header
            SliverAppBar(
              expandedHeight: 70,
              pinned: true,
              backgroundColor: const Color(0xFF0A0A0F),
              flexibleSpace: FlexibleSpaceBar(
                title: const Text(
                  "❤️ Favorite Movies",
                  style: TextStyle(fontWeight: FontWeight.bold, fontSize: 18),
                ),
                background: Container(
                  decoration: const BoxDecoration(
                    gradient: LinearGradient(
                      colors: [Color(0xFF9333EA), Color(0xFF1E3A8A)],
                      begin: Alignment.topLeft,
                      end: Alignment.bottomRight,
                    ),
                  ),
                ),
              ),
            ),

            /// 🎥 Movie Grid
            controller.moviesList.isEmpty
                ? const SliverFillRemaining(
                    hasScrollBody: false,
                    child: Center(
                      child: Text(
                        "No favorite movies yet ❤️",
                        style: TextStyle(color: Colors.white54, fontSize: 16),
                      ),
                    ),
                  )
                : SliverPadding(
                    padding: const EdgeInsets.all(14),
                    sliver: SliverGrid(
                      delegate: SliverChildBuilderDelegate((context, index) {
                        final movie = controller.moviesList[index];

                        return _movieCard(movie);
                      }, childCount: controller.moviesList.length),
                      gridDelegate:
                          const SliverGridDelegateWithFixedCrossAxisCount(
                            crossAxisCount: 2,
                            mainAxisSpacing: 14,
                            crossAxisSpacing: 14,
                            childAspectRatio: 0.65,
                          ),
                    ),
                  ),
          ],
        );
      }),
    );
  }

  Widget _movieCard(Movie movie) {
    return GestureDetector(
      onTap: () => controller.goToMovieDetail(movie),
      child: Container(
        decoration: BoxDecoration(
          borderRadius: BorderRadius.circular(18),
          gradient: const LinearGradient(
            colors: [Color(0xFF1C1C2E), Color(0xFF0F0F1A)],
            begin: Alignment.topLeft,
            end: Alignment.bottomRight,
          ),
          boxShadow: [
            BoxShadow(
              color: const Color(0xFF9333EA).withOpacity(0.2),
              blurRadius: 15,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(18),
          child: Stack(
            children: [
              /// Poster
              Positioned.fill(
                child: Image.asset(
                  'assets${movie.poster_url}',
                  fit: BoxFit.cover,
                ),
              ),

              /// Dark Overlay
              Positioned.fill(
                child: Container(
                  decoration: BoxDecoration(
                    gradient: LinearGradient(
                      begin: Alignment.bottomCenter,
                      end: Alignment.topCenter,
                      colors: [
                        Colors.black.withOpacity(0.8),
                        Colors.transparent,
                      ],
                    ),
                  ),
                ),
              ),

              /// Title
              Positioned(
                bottom: 12,
                left: 10,
                right: 10,
                child: Text(
                  movie.title,
                  maxLines: 2,
                  overflow: TextOverflow.ellipsis,
                  style: const TextStyle(
                    color: Colors.white,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),

              /// Remove Favorite Button
              Positioned(
                top: 10,
                right: 10,
                child: GestureDetector(
                  child: Container(
                    padding: const EdgeInsets.all(6),
                    decoration: BoxDecoration(
                      shape: BoxShape.circle,
                      color: Colors.black.withOpacity(0.6),
                    ),
                    child: const Icon(
                      Icons.favorite,
                      color: Colors.redAccent,
                      size: 18,
                    ),
                  ),
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
