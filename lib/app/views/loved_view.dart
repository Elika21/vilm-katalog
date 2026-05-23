import 'package:cached_network_image/cached_network_image.dart';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/loved_controller.dart';
import '../theme/app_theme.dart';

class LovedView extends StatelessWidget {
  const LovedView({super.key});

  @override
  Widget build(BuildContext context) {
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
      child: SafeArea(
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            _header(),
            Expanded(child: _watchlist()),
          ],
        ),
      ),
    );
  }

  Widget _header() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 8),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text('Film Favorit',
              style: TextStyle(
                  fontSize: 28,
                  fontWeight: FontWeight.w900,
                  color: AppTheme.textPrimary)),
          SizedBox(height: 3),
          Text('Daftar film yang kamu sukai',
              style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
        ],
      ),
    );
  }

  Widget _watchlist() {
    final LovedController lc = Get.find<LovedController>();

    return Obx(() {
      if (lc.watchlist.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(24),
                  decoration: BoxDecoration(
                      color: AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(30)),
                  child: const Icon(Icons.favorite_border_rounded,
                      color: AppTheme.textMuted, size: 62),
                ),
                const SizedBox(height: 18),
                const Text('Belum ada favorit',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 18,
                        fontWeight: FontWeight.w800)),
                const SizedBox(height: 6),
                const Text(
                    'Tekan tombol hati di detail film untuk menyimpan favorit.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textMuted)),
              ],
            ),
          ),
        );
      }

      return ListView.separated(
        padding: const EdgeInsets.fromLTRB(20, 18, 20, 120),
        physics: const BouncingScrollPhysics(),
        itemCount: lc.watchlist.length,
        separatorBuilder: (_, __) => const SizedBox(height: 14),
        itemBuilder: (_, i) {
          final movie = lc.watchlist[i];
          return InkWell(
            onTap: () => Get.toNamed('/detail', arguments: movie),
            borderRadius: BorderRadius.circular(24),
            child: Container(
              padding: const EdgeInsets.all(12),
              decoration: BoxDecoration(
                color: AppTheme.cardDark,
                borderRadius: BorderRadius.circular(24),
                border: Border.all(color: AppTheme.glassBorder),
              ),
              child: Row(
                children: [
                  ClipRRect(
                    borderRadius: BorderRadius.circular(18),
                    child: CachedNetworkImage(
                      imageUrl: movie.gambarPoster,
                      width: 78,
                      height: 110,
                      fit: BoxFit.cover,
                      errorWidget: (_, __, ___) => Container(
                        width: 78,
                        height: 110,
                        color: AppTheme.surfaceDark,
                        child: const Icon(Icons.movie_outlined,
                            color: AppTheme.textMuted),
                      ),
                    ),
                  ),
                  const SizedBox(width: 14),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: [
                        Text(movie.judul,
                            maxLines: 2,
                            overflow: TextOverflow.ellipsis,
                            style: const TextStyle(
                                color: AppTheme.textPrimary,
                                fontSize: 16,
                                fontWeight: FontWeight.w800)),
                        const SizedBox(height: 8),
                        Row(
                          children: [
                            const Icon(Icons.star_rounded,
                                color: AppTheme.accentGold, size: 18),
                            const SizedBox(width: 4),
                            Text(movie.skorRating.toStringAsFixed(1),
                                style: const TextStyle(
                                    color: AppTheme.textSecondary,
                                    fontWeight: FontWeight.w700)),
                            const SizedBox(width: 10),
                            Expanded(
                                child: Text(movie.kategori,
                                    maxLines: 1,
                                    overflow: TextOverflow.ellipsis,
                                    style: const TextStyle(
                                        color: AppTheme.textMuted,
                                        fontSize: 12))),
                          ],
                        ),
                      ],
                    ),
                  ),
                  IconButton(
                    onPressed: () => lc.toggleWatchlist(movie),
                    icon: const Icon(Icons.favorite_rounded,
                        color: AppTheme.primaryRed),
                  ),
                ],
              ),
            ),
          );
        },
      );
    });
  }
}
