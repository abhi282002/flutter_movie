import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:flutter/rendering.dart';
import 'package:get/get.dart';
import 'package:mycard/controller/movie_controller.dart';

class MovieListPage extends GetView<MovieController> {
  const MovieListPage({Key? key}) : super(key: key);

  static const _gold = Color(0xFFD4A853);
  static const _goldDim = Color(0xFF9A7535);
  static const _ink = Color(0xFF080810);
  static const _surface = Color(0xFF10101A);
  static const _surfaceHigh = Color(0xFF1A1A28);
  static const _white80 = Color(0xCCFFFFFF);

  static const _white40 = Color(0x66FFFFFF);
  static const _white15 = Color(0x26FFFFFF);
  static const _white08 = Color(0x14FFFFFF);

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: _ink,
      body: Obx(() {
        if (controller.isLoading.value) {
          return const Center(child: _LoadingIndicator());
        }

        return Stack(
          children: [
            _buildBackgroundPoster(),
            _buildFilmGrainOverlay(),
            CustomScrollView(
              physics: const BouncingScrollPhysics(),
              slivers: [
                const SliverToBoxAdapter(child: SizedBox(height: 64)),

                SliverToBoxAdapter(child: _buildHeader()),

                const SliverToBoxAdapter(child: SizedBox(height: 20)),

                SliverToBoxAdapter(child: _buildSearchBar()),

                const SliverToBoxAdapter(child: SizedBox(height: 28)),

                // 🔥 Animated Center Card
                SliverToBoxAdapter(child: _buildAnimatedCenterCard()),

                const SliverToBoxAdapter(child: SizedBox(height: 4)),

                // 🎬 Netflix Slider
                SliverToBoxAdapter(
                  child: SizedBox(height: 320, child: _buildNetflixSlider()),
                ),

                const SliverToBoxAdapter(child: SizedBox(height: 32)),

                // Section label
                SliverToBoxAdapter(child: _buildSectionLabel('All Films')),

                const SliverToBoxAdapter(child: SizedBox(height: 16)),

                _buildMovieGrid(),

                const SliverToBoxAdapter(child: SizedBox(height: 120)),
              ],
            ),
          ],
        );
      }),
    );
  }

  Widget _buildHeader() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        crossAxisAlignment: CrossAxisAlignment.end,
        children: [
          Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text(
                'CINEMA',
                style: TextStyle(
                  fontFamily: 'serif',
                  fontSize: 11,
                  letterSpacing: 6,
                  color: _gold,
                  fontWeight: FontWeight.w600,
                ),
              ),
              const SizedBox(height: 2),
              const Text(
                'Discover',
                style: TextStyle(
                  fontFamily: 'Georgia',
                  fontSize: 34,
                  color: Colors.white,
                  fontWeight: FontWeight.w700,
                  height: 1.0,
                ),
              ),
            ],
          ),
          const Spacer(),
          Container(
            width: 40,
            height: 40,
            decoration: BoxDecoration(
              shape: BoxShape.circle,
              border: Border.all(color: _gold, width: 1.5),
              color: _white08,
            ),
            child: const Icon(
              Icons.person_outline_rounded,
              color: Colors.white70,
              size: 20,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildSectionLabel(String label) {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Row(
        children: [
          Container(width: 3, height: 18, color: _gold),
          const SizedBox(width: 10),
          Text(
            label.toUpperCase(),
            style: const TextStyle(
              fontSize: 11,
              letterSpacing: 4,
              color: Colors.white70,
              fontWeight: FontWeight.w600,
            ),
          ),
        ],
      ),
    );
  }

  Widget _buildAnimatedCenterCard() {
    return Obx(() {
      final movie = controller.currentMovie;
      if (movie == null) return const SizedBox();

      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        transitionBuilder: (child, animation) {
          return FadeTransition(
            opacity: animation,
            child: ScaleTransition(
              scale: Tween(begin: 0.95, end: 1.0).animate(animation),
              child: child,
            ),
          );
        },
        child: Container(
          key: ValueKey(movie.id),
          margin: const EdgeInsets.symmetric(horizontal: 24),
          height: 320,
          child: GestureDetector(
            onTap: () => controller.goToMovieDetail(movie),
            child: _CinemaCard(
              child: Stack(
                fit: StackFit.expand,
                children: [
                  // Poster
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Image.asset(
                      'assets${movie.poster_url}',
                      fit: BoxFit.cover,
                    ),
                  ),

                  // Vignette
                  ClipRRect(
                    borderRadius: BorderRadius.circular(20),
                    child: Container(
                      decoration: BoxDecoration(
                        gradient: LinearGradient(
                          begin: Alignment.topCenter,
                          end: Alignment.bottomCenter,
                          stops: const [0.45, 1.0],
                          colors: [
                            Colors.transparent,
                            Colors.black.withOpacity(0.92),
                          ],
                        ),
                      ),
                    ),
                  ),

                  // Title area
                  Positioned(
                    bottom: 0,
                    left: 0,
                    right: 0,
                    child: Padding(
                      padding: const EdgeInsets.fromLTRB(20, 0, 20, 20),
                      child: Column(
                        crossAxisAlignment: CrossAxisAlignment.start,
                        children: [
                          Row(
                            children: [
                              Container(
                                padding: const EdgeInsets.symmetric(
                                  horizontal: 8,
                                  vertical: 3,
                                ),
                                decoration: BoxDecoration(
                                  color: _gold,
                                  borderRadius: BorderRadius.circular(4),
                                ),
                                child: const Text(
                                  'FEATURED',
                                  style: TextStyle(
                                    fontSize: 9,
                                    letterSpacing: 2,
                                    color: _ink,
                                    fontWeight: FontWeight.w800,
                                  ),
                                ),
                              ),
                            ],
                          ),
                          const SizedBox(height: 8),
                          Text(
                            movie.title,
                            style: const TextStyle(
                              fontFamily: 'Georgia',
                              color: Colors.white,
                              fontSize: 24,
                              fontWeight: FontWeight.bold,
                              height: 1.2,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ),

                  // Top-right play hint
                  Positioned(
                    top: 16,
                    right: 16,
                    child: Container(
                      width: 36,
                      height: 36,
                      decoration: BoxDecoration(
                        shape: BoxShape.circle,
                        color: _gold.withOpacity(0.9),
                        boxShadow: [
                          BoxShadow(
                            color: _gold.withOpacity(0.4),
                            blurRadius: 12,
                            spreadRadius: 2,
                          ),
                        ],
                      ),
                      child: const Icon(
                        Icons.play_arrow_rounded,
                        color: _ink,
                        size: 20,
                      ),
                    ),
                  ),
                ],
              ),
            ),
          ),
        ),
      );
    });
  }

  Widget _buildNetflixSlider() {
    return _NetflixSlider(controller: controller);
  }

  Widget _buildMovieGrid() {
    return Obx(() {
      if (controller.filteredMovies.isEmpty) {
        return SliverToBoxAdapter(
          child: Center(
            child: Padding(
              padding: const EdgeInsets.all(40),
              child: Column(
                children: [
                  Icon(
                    Icons.movie_filter_outlined,
                    color: _gold.withOpacity(0.4),
                    size: 48,
                  ),
                  const SizedBox(height: 16),
                  const Text(
                    'No films found',
                    style: TextStyle(
                      color: Colors.white38,
                      fontSize: 15,
                      letterSpacing: 1,
                    ),
                  ),
                ],
              ),
            ),
          ),
        );
      }

      return SliverPadding(
        padding: const EdgeInsets.symmetric(horizontal: 24),
        sliver: SliverGrid(
          delegate: SliverChildBuilderDelegate((context, index) {
            final movie = controller.filteredMovies[index];

            return GestureDetector(
              onTap: () => controller.goToMovieDetail(movie),
              child: _CinemaCard(
                child: Stack(
                  fit: StackFit.expand,
                  children: [
                    // Poster
                    Image.asset(
                      'assets${movie.poster_url}',
                      fit: BoxFit.cover,
                      errorBuilder: (_, __, ___) => Container(
                        color: _surfaceHigh,
                        child: Icon(
                          Icons.movie_outlined,
                          color: _gold.withOpacity(0.3),
                          size: 36,
                        ),
                      ),
                    ),

                    Positioned(
                      bottom: 0,
                      left: 0,
                      right: 0,
                      child: Container(
                        padding: const EdgeInsets.fromLTRB(10, 32, 10, 12),
                        decoration: BoxDecoration(
                          gradient: LinearGradient(
                            begin: Alignment.topCenter,
                            end: Alignment.bottomCenter,
                            colors: [
                              Colors.transparent,
                              Colors.black.withOpacity(0.9),
                            ],
                          ),
                        ),
                        child: Text(
                          movie.title,
                          style: const TextStyle(
                            fontFamily: 'Georgia',
                            color: Colors.white,
                            fontSize: 13,
                            fontWeight: FontWeight.w600,
                            height: 1.3,
                          ),
                          maxLines: 2,
                          overflow: TextOverflow.ellipsis,
                        ),
                      ),
                    ),

                    Positioned(
                      top: 10,
                      right: 10,
                      child: Container(
                        width: 6,
                        height: 6,
                        decoration: const BoxDecoration(
                          shape: BoxShape.circle,
                          color: _gold,
                        ),
                      ),
                    ),
                  ],
                ),
              ),
            );
          }, childCount: controller.filteredMovies.length),
          gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
            crossAxisCount: 2,
            crossAxisSpacing: 16,
            mainAxisSpacing: 16,
            childAspectRatio: 0.7,
          ),
        ),
      );
    });
  }

  Widget _buildBackgroundPoster() {
    return Obx(() {
      final movie = controller.currentMovie;
      if (movie == null) return const SizedBox();

      return AnimatedSwitcher(
        duration: const Duration(milliseconds: 500),
        child: Container(
          key: ValueKey(movie.id),
          decoration: BoxDecoration(
            image: DecorationImage(
              image: AssetImage('assets${movie.poster_url}'),
              fit: BoxFit.cover,
            ),
          ),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 28, sigmaY: 28),
            child: Container(
              decoration: BoxDecoration(
                gradient: LinearGradient(
                  begin: Alignment.topCenter,
                  end: Alignment.bottomCenter,
                  stops: const [0.0, 0.4, 1.0],
                  colors: [
                    _ink.withOpacity(0.72),
                    _ink.withOpacity(0.82),
                    _ink.withOpacity(0.97),
                  ],
                ),
              ),
            ),
          ),
        ),
      );
    });
  }

  // ─── Film Grain Overlay ───────────────────────────────────────────────────
  Widget _buildFilmGrainOverlay() {
    return Positioned.fill(
      child: IgnorePointer(child: CustomPaint(painter: _GrainPainter())),
    );
  }

  // ─── Search Bar ───────────────────────────────────────────────────────────
  Widget _buildSearchBar() {
    return Padding(
      padding: const EdgeInsets.symmetric(horizontal: 24),
      child: Container(
        decoration: BoxDecoration(
          color: _white08,
          borderRadius: BorderRadius.circular(14),
          border: Border.all(color: _white15, width: 1),
          boxShadow: [
            BoxShadow(
              color: Colors.black.withOpacity(0.3),
              blurRadius: 20,
              offset: const Offset(0, 6),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(14),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 12, sigmaY: 12),
            child: TextField(
              controller: controller.searchController,
              onChanged: controller.searchMovies,
              style: const TextStyle(color: Colors.white, fontSize: 15),
              cursorColor: _gold,
              decoration: InputDecoration(
                hintText: 'Search films...',
                hintStyle: TextStyle(color: _white40, fontSize: 15),
                prefixIcon: Padding(
                  padding: const EdgeInsets.only(left: 16, right: 12),
                  child: Icon(
                    Icons.search_rounded,
                    color: _gold.withOpacity(0.8),
                    size: 22,
                  ),
                ),
                prefixIconConstraints: const BoxConstraints(
                  minWidth: 0,
                  minHeight: 0,
                ),
                suffixIcon: Obx(
                  () => controller.searchQuery.value.isNotEmpty
                      ? IconButton(
                          icon: const Icon(
                            Icons.close_rounded,
                            color: Colors.white54,
                            size: 18,
                          ),
                          onPressed: controller.clearSearch,
                        )
                      : const SizedBox(),
                ),
                border: InputBorder.none,
                contentPadding: const EdgeInsets.symmetric(vertical: 16),
              ),
            ),
          ),
        ),
      ),
    );
  }
}

class _NetflixSlider extends StatefulWidget {
  const _NetflixSlider({required this.controller});
  final MovieController controller;

  @override
  State<_NetflixSlider> createState() => _NetflixSliderState();
}

class _NetflixSliderState extends State<_NetflixSlider> {
  static const _gold = Color(0xFFD4A853);

  @override
  Widget build(BuildContext context) {
    return Obx(() {
      final movies = widget.controller.filteredMovies;
      return PageView.builder(
        controller: widget.controller.pageController,
        itemCount: movies.length,
        itemBuilder: (context, index) {
          return AnimatedBuilder(
            animation: widget.controller.pageController,
            builder: (context, child) {
              double scale = 0.8;

              if (widget.controller.pageController.hasClients &&
                  widget.controller.pageController.position.haveDimensions) {
                final page = widget.controller.pageController.page ?? 0.0;

                // Distance from current page
                double distance = ((page) - index).abs();

                // Convert distance to scale
                scale = (1 - (distance * 0.3)).clamp(0.75, 1.0);
              }

              return Center(
                child: Transform.scale(scale: scale, child: child),
              );
            },
            child: GestureDetector(
              onTap: () => widget.controller.goToMovieDetail(movies[index]),
              child: Container(
                decoration: BoxDecoration(
                  borderRadius: BorderRadius.circular(18),
                  boxShadow: [
                    BoxShadow(
                      color: _gold.withOpacity(0.08),
                      blurRadius: 24,
                      offset: const Offset(0, 12),
                    ),
                    BoxShadow(
                      color: Colors.black.withOpacity(0.5),
                      blurRadius: 16,
                      offset: const Offset(0, 8),
                    ),
                  ],
                ),
                child: ClipRRect(
                  borderRadius: BorderRadius.circular(18),
                  child: AspectRatio(
                    aspectRatio: 0.7,
                    child: Stack(
                      fit: StackFit.expand,
                      children: [
                        Image.asset(
                          'assets${movies[index].poster_url}',
                          fit: BoxFit.cover,
                        ),
                        // Subtle gold shimmer border
                        Container(
                          decoration: BoxDecoration(
                            border: Border.all(
                              color: _gold.withOpacity(0.25),
                              width: 1,
                            ),
                            borderRadius: BorderRadius.circular(18),
                          ),
                        ),
                      ],
                    ),
                  ),
                ),
              ),
            ),
          );
        },
      );
    });
  }
}

// ─── Cinema Card (Glass + Border) ─────────────────────────────────────────────
class _CinemaCard extends StatelessWidget {
  const _CinemaCard({required this.child});
  final Widget child;

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: BoxDecoration(
        borderRadius: BorderRadius.circular(20),
        border: Border.all(
          color: const Color(0x1AD4A853), // gold @ 10%
          width: 1,
        ),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.55),
            blurRadius: 20,
            offset: const Offset(0, 10),
          ),
        ],
      ),
      child: ClipRRect(borderRadius: BorderRadius.circular(20), child: child),
    );
  }
}

class _LoadingIndicator extends StatelessWidget {
  const _LoadingIndicator();

  @override
  Widget build(BuildContext context) {
    return Column(
      mainAxisSize: MainAxisSize.min,
      children: [
        SizedBox(
          width: 40,
          height: 40,
          child: CircularProgressIndicator(
            color: const Color(0xFFD4A853),
            strokeWidth: 2,
            backgroundColor: Colors.white10,
          ),
        ),
        const SizedBox(height: 16),
        const Text(
          'LOADING',
          style: TextStyle(
            fontSize: 10,
            letterSpacing: 5,
            color: Color(0xFFD4A853),
            fontWeight: FontWeight.w600,
          ),
        ),
      ],
    );
  }
}

class _GrainPainter extends CustomPainter {
  @override
  void paint(Canvas canvas, Size size) {
    final paint = Paint()
      ..shader = RadialGradient(
        center: Alignment.center,
        radius: 1.2,
        colors: [Colors.transparent, Colors.black.withOpacity(0.35)],
      ).createShader(Rect.fromLTWH(0, 0, size.width, size.height));

    canvas.drawRect(Rect.fromLTWH(0, 0, size.width, size.height), paint);
  }

  @override
  bool shouldRepaint(covariant CustomPainter oldDelegate) => false;
}
