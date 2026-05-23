import 'dart:async';

import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';

import '../controllers/auth_controller.dart';
import '../controllers/home_controller.dart';
import '../controllers/movie_controller.dart';
import '../models/movie_model.dart';
import '../theme/app_theme.dart';
import 'widgets/movie_card.dart';
import 'widgets/shimmer_loading.dart';

class HomeView extends StatefulWidget {
  const HomeView({super.key});

  @override
  State<HomeView> createState() => _HomeViewState();
}

class _HomeViewState extends State<HomeView> {
  final HomeController _hc = Get.find<HomeController>();
  final MovieController _mc = Get.find<MovieController>();
  final AuthController _ac = Get.find<AuthController>();

  final PageController _bannerController = PageController(
    viewportFraction: 0.88,
  );

  Timer? _bannerTimer;
  int _currentBanner = 0;

  static const Color redColor = Color(0xFFAB1509);
  static const Color darkCard = Color(0xFF2A1612);

  @override
  void initState() {
    super.initState();

    _bannerTimer = Timer.periodic(
      const Duration(seconds: 4),
      (_) {
        final banners = _bannerMovies;

        if (banners.isEmpty) return;
        if (!_bannerController.hasClients) return;

        _currentBanner++;

        if (_currentBanner >= banners.length) {
          _currentBanner = 0;
        }

        _bannerController.animateToPage(
          _currentBanner,
          duration: const Duration(milliseconds: 600),
          curve: Curves.easeInOut,
        );
      },
    );
  }

  @override
  void dispose() {
    _bannerTimer?.cancel();
    _bannerController.dispose();
    super.dispose();
  }

  List<MovieModel> get _bannerMovies {
    if (_hc.featuredMovies.isNotEmpty) {
      return _hc.featuredMovies.take(5).toList();
    }

    return _hc.allMovies.take(5).toList();
  }

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(
        gradient: AppTheme.primaryGradient,
      ),
      child: SafeArea(
        child: RefreshIndicator(
          onRefresh: _mc.fetchMovies,
          color: redColor,
          child: Obx(() {
            if (_mc.isLoading.value) {
              return const ShimmerLoading();
            }

            if (_hc.allMovies.isEmpty) {
              return _emptyState();
            }

            return CustomScrollView(
              physics: const BouncingScrollPhysics(
                parent: AlwaysScrollableScrollPhysics(),
              ),
              slivers: [
                SliverToBoxAdapter(
                  child: _header(),
                ),
                SliverToBoxAdapter(
                  child: _movingBanner(),
                ),
                SliverToBoxAdapter(
                  child: _movieSection(
                    'Paling Populer',
                    _hc.trendingMovies.isEmpty
                        ? _hc.allMovies
                        : _hc.trendingMovies,
                  ),
                ),
                SliverToBoxAdapter(
                  child: _movieSection(
                    'Rilis Terbaru',
                    _hc.newReleases,
                  ),
                ),
                const SliverToBoxAdapter(
                  child: SizedBox(height: 110),
                ),
              ],
            );
          }),
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 20, 20, 16),
      child: Row(
        children: [
          Expanded(
            child: Obx(() {
              final email = _ac.userEmail.value;
              final name = email.isEmpty ? 'CineLog' : email.split('@').first;

              return Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text(
                    'Selamat datang 👋',
                    style: TextStyle(
                      color: AppTheme.textMuted,
                      fontSize: 13,
                    ),
                  ),
                  const SizedBox(height: 5),
                  Text(
                    name,
                    maxLines: 1,
                    overflow: TextOverflow.ellipsis,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 25,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ],
              );
            }),
          ),
          Obx(
            () => _ac.isAdmin.value
                ? IconButton.filled(
                    style: IconButton.styleFrom(
                      backgroundColor: redColor,
                    ),
                    onPressed: () {
                      Get.toNamed('/admin-form');
                    },
                    icon: const Icon(
                      Icons.add_rounded,
                      color: Colors.white,
                    ),
                  )
                : Container(
                    width: 44,
                    height: 44,
                    decoration: BoxDecoration(
                      color: darkCard,
                      borderRadius: BorderRadius.circular(16),
                      border: Border.all(
                        color: Colors.white10,
                      ),
                    ),
                    child: const Icon(
                      Icons.movie_creation_rounded,
                      color: redColor,
                    ),
                  ),
          ),
        ],
      ),
    );
  }

  Widget _movingBanner() {
    final banners = _bannerMovies;

    if (banners.isEmpty) {
      return const SizedBox.shrink();
    }

    return Column(
      children: [
        SizedBox(
          height: 330,
          child: PageView.builder(
            controller: _bannerController,
            itemCount: banners.length,
            onPageChanged: (index) {
              setState(() {
                _currentBanner = index;
              });
            },
            itemBuilder: (context, index) {
              final movie = banners[index];

              return AnimatedBuilder(
                animation: _bannerController,
                builder: (context, child) {
                  double value = 1.0;

                  if (_bannerController.position.haveDimensions) {
                    value = _bannerController.page! - index;
                    value = (1 - (value.abs() * 0.12)).clamp(0.88, 1.0);
                  }

                  return Transform.scale(
                    scale: value,
                    child: child,
                  );
                },
                child: _bannerItem(movie),
              );
            },
          ),
        ),
        const SizedBox(height: 14),
        Row(
          mainAxisAlignment: MainAxisAlignment.center,
          children: List.generate(
            banners.length,
            (index) {
              final isActive = index == _currentBanner;

              return AnimatedContainer(
                duration: const Duration(milliseconds: 300),
                margin: const EdgeInsets.symmetric(horizontal: 4),
                width: isActive ? 22 : 7,
                height: 7,
                decoration: BoxDecoration(
                  color: isActive ? redColor : Colors.white24,
                  borderRadius: BorderRadius.circular(20),
                ),
              );
            },
          ),
        ),
      ],
    );
  }

  Widget _bannerItem(MovieModel movie) {
    final imageUrl =
        movie.gambarSampul.isNotEmpty ? movie.gambarSampul : movie.gambarPoster;

    return GestureDetector(
      onTap: () {
        Get.toNamed(
          '/detail',
          arguments: movie,
        );
      },
      child: Container(
        margin: const EdgeInsets.symmetric(horizontal: 6),
        decoration: BoxDecoration(
          color: darkCard,
          borderRadius: BorderRadius.circular(30),
          boxShadow: [
            BoxShadow(
              color: redColor.withValues(alpha: 0.22),
              blurRadius: 28,
              offset: const Offset(0, 16),
            ),
          ],
        ),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(30),
          child: Stack(
            fit: StackFit.expand,
            children: [
              CachedNetworkImage(
                imageUrl: imageUrl,
                fit: BoxFit.cover,
                placeholder: (_, __) => Container(
                  color: darkCard,
                ),
                errorWidget: (_, __, ___) => Container(
                  color: darkCard,
                  child: const Icon(
                    Icons.movie_rounded,
                    color: AppTheme.textMuted,
                    size: 64,
                  ),
                ),
              ),
              Container(
                decoration: BoxDecoration(
                  gradient: LinearGradient(
                    colors: [
                      Colors.black.withValues(alpha: 0.88),
                      Colors.black.withValues(alpha: 0.28),
                      Colors.transparent,
                    ],
                    begin: Alignment.bottomCenter,
                    end: Alignment.topCenter,
                  ),
                ),
              ),
              Positioned(
                left: 20,
                right: 20,
                bottom: 22,
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 12,
                        vertical: 6,
                      ),
                      decoration: BoxDecoration(
                        color: redColor,
                        borderRadius: BorderRadius.circular(999),
                      ),
                      child: const Text(
                        'Rekomendasi Hari Ini',
                        style: TextStyle(
                          color: Colors.white,
                          fontSize: 11,
                          fontWeight: FontWeight.w800,
                        ),
                      ),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      movie.judul,
                      maxLines: 1,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(
                        color: Colors.white,
                        fontSize: 18,
                        height: 1.2,
                        fontWeight: FontWeight.w700,
                      ),
                    ),
                    const SizedBox(height: 12),
                    Row(
                      children: [
                        const Icon(
                          Icons.star_rounded,
                          color: AppTheme.accentGold,
                          size: 20,
                        ),
                        const SizedBox(width: 5),
                        Text(
                          movie.skorRating.toStringAsFixed(1),
                          style: const TextStyle(
                            color: Colors.white,
                            fontWeight: FontWeight.w800,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Container(
                          width: 5,
                          height: 5,
                          decoration: const BoxDecoration(
                            color: Colors.white54,
                            shape: BoxShape.circle,
                          ),
                        ),
                        const SizedBox(width: 12),
                        Expanded(
                          child: Text(
                            movie.kategori,
                            maxLines: 1,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                              color: AppTheme.textSecondary,
                              fontWeight: FontWeight.w600,
                            ),
                          ),
                        ),
                      ],
                    ),
                    const SizedBox(height: 18),
                    Container(
                      padding: const EdgeInsets.symmetric(
                        horizontal: 16,
                        vertical: 11,
                      ),
                      decoration: BoxDecoration(
                        color: redColor,
                        borderRadius: BorderRadius.circular(16),
                      ),
                      child: const Row(
                        mainAxisSize: MainAxisSize.min,
                        children: [
                          Icon(
                            Icons.play_arrow_rounded,
                            color: Colors.white,
                            size: 20,
                          ),
                          SizedBox(width: 6),
                          Text(
                            'Lihat Detail',
                            style: TextStyle(
                              color: Colors.white,
                              fontWeight: FontWeight.w800,
                            ),
                          ),
                        ],
                      ),
                    ),
                  ],
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }

  Widget _movieSection(
    String title,
    List<MovieModel> movies,
  ) {
    if (movies.isEmpty) {
      return const SizedBox.shrink();
    }

    return Padding(
      padding: const EdgeInsets.only(top: 28),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Padding(
            padding: const EdgeInsets.symmetric(horizontal: 20),
            child: Row(
              children: [
                Container(
                  width: 5,
                  height: 24,
                  decoration: BoxDecoration(
                    color: redColor,
                    borderRadius: BorderRadius.circular(10),
                  ),
                ),
                const SizedBox(width: 10),
                Expanded(
                  child: Text(
                    title,
                    style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 21,
                      fontWeight: FontWeight.w900,
                    ),
                  ),
                ),
                Text(
                  '${movies.length} film',
                  style: const TextStyle(
                    color: AppTheme.textMuted,
                    fontSize: 12,
                  ),
                ),
              ],
            ),
          ),
          const SizedBox(height: 16),
          SizedBox(
            height: 270,
            child: ListView.separated(
              padding: const EdgeInsets.symmetric(horizontal: 20),
              scrollDirection: Axis.horizontal,
              itemCount: movies.length,
              separatorBuilder: (_, __) => const SizedBox(width: 14),
              itemBuilder: (_, index) {
                final movie = movies[index];

                return MovieCard(
                  movie: movie,
                  onTap: () {
                    Get.toNamed(
                      '/detail',
                      arguments: movie,
                    );
                  },
                );
              },
            ),
          ),
        ],
      ),
    );
  }

  Widget _emptyState() {
    return ListView(
      physics: const AlwaysScrollableScrollPhysics(),
      children: const [
        SizedBox(height: 220),
        Icon(
          Icons.movie_filter_outlined,
          color: AppTheme.textMuted,
          size: 72,
        ),
        SizedBox(height: 16),
        Center(
          child: Text(
            'Belum ada data film',
            style: TextStyle(
              color: AppTheme.textMuted,
              fontSize: 16,
            ),
          ),
        ),
      ],
    );
  }
}
