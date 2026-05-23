import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/search_controller.dart' as app;
import '../theme/app_theme.dart';
import 'widgets/movie_card.dart';

class SearchView extends StatefulWidget {
  const SearchView({super.key});

  @override
  State<SearchView> createState() => _SearchViewState();
}

class _SearchViewState extends State<SearchView>
    with AutomaticKeepAliveClientMixin {
  final app.SearchController _sc = Get.find<app.SearchController>();

  @override
  bool get wantKeepAlive => true;

  @override
  Widget build(BuildContext context) {
    super.build(context);
    return Container(
      decoration: const BoxDecoration(gradient: AppTheme.primaryGradient),
      child: SafeArea(
        child: Column(
          children: [
            _header(context),
            _searchInput(),
            Expanded(child: _content()),
          ],
        ),
      ),
    );
  }

  Widget _header(BuildContext context) {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 18, 20, 10),
      child: Row(
        children: [
          const Expanded(
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              children: [
                Text('Cari Film',
                    style: TextStyle(
                        color: AppTheme.textPrimary,
                        fontSize: 28,
                        fontWeight: FontWeight.w900)),
                SizedBox(height: 4),
                Text('Temukan film favoritmu',
                    style: TextStyle(color: AppTheme.textMuted, fontSize: 13)),
              ],
            ),
          ),
          IconButton.filledTonal(
            style: IconButton.styleFrom(
              backgroundColor: const Color(0xffE50914),
            ),
            onPressed: () => _showSortSheet(context),
            icon: const Icon(
              Icons.tune_rounded,
              color: Colors.white,
            ),
          ),
        ],
      ),
    );
  }

  Widget _searchInput() {
    return Padding(
      padding: const EdgeInsets.fromLTRB(20, 4, 20, 12),
      child: Obx(
        () => TextField(
          controller: _sc.searchTextController,
          onChanged: _sc.onSearchChanged,
          onSubmitted: (_) => _sc.submitSearch(),
          style: const TextStyle(color: AppTheme.textPrimary),
          decoration: InputDecoration(
            hintText: 'Ketik judul atau kategori...',
            prefixIcon: const Icon(Icons.search_rounded),
            suffixIcon: _sc.searchQuery.value.isNotEmpty
                ? IconButton(
                    onPressed: _sc.clearSearch,
                    icon: const Icon(Icons.close_rounded),
                  )
                : null,
          ),
        ),
      ),
    );
  }

  Widget _content() {
    return Obx(() {
      final list = _sc.filteredMovies;
      if (list.isEmpty) {
        return Center(
          child: Padding(
            padding: const EdgeInsets.all(28),
            child: Column(
              mainAxisAlignment: MainAxisAlignment.center,
              children: [
                Container(
                  padding: const EdgeInsets.all(22),
                  decoration: BoxDecoration(
                      color: AppTheme.cardDark,
                      borderRadius: BorderRadius.circular(28)),
                  child: const Icon(Icons.search_off_rounded,
                      color: AppTheme.textMuted, size: 56),
                ),
                const SizedBox(height: 18),
                Text(
                  _sc.searchQuery.value.isEmpty
                      ? 'Mulai cari film'
                      : 'Film tidak ditemukan',
                  style: const TextStyle(
                      color: AppTheme.textPrimary,
                      fontSize: 18,
                      fontWeight: FontWeight.w800),
                ),
                const SizedBox(height: 6),
                const Text('Coba gunakan kata kunci lain.',
                    textAlign: TextAlign.center,
                    style: TextStyle(color: AppTheme.textMuted)),
              ],
            ),
          ),
        );
      }

      return GridView.builder(
        padding: const EdgeInsets.fromLTRB(20, 10, 20, 120),
        physics: const BouncingScrollPhysics(
            parent: AlwaysScrollableScrollPhysics()),
        gridDelegate: const SliverGridDelegateWithFixedCrossAxisCount(
          crossAxisCount: 2,
          childAspectRatio: 0.58,
          mainAxisSpacing: 18,
          crossAxisSpacing: 16,
        ),
        itemCount: list.length,
        itemBuilder: (_, i) => MovieCard(
          movie: list[i],
          width: double.infinity,
          onTap: () => Get.toNamed('/detail', arguments: list[i]),
        ),
      );
    });
  }

  void _showSortSheet(BuildContext context) {
    Get.bottomSheet(
      Container(
        padding: const EdgeInsets.fromLTRB(20, 12, 20, 28),
        decoration: const BoxDecoration(
          color: AppTheme.surfaceDark,
          borderRadius: BorderRadius.vertical(top: Radius.circular(30)),
        ),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Center(
              child: Container(
                  width: 42,
                  height: 5,
                  decoration: BoxDecoration(
                      color: AppTheme.textMuted,
                      borderRadius: BorderRadius.circular(99))),
            ),
            const SizedBox(height: 22),
            const Text('Urutkan Film',
                style: TextStyle(
                    fontSize: 21,
                    fontWeight: FontWeight.w800,
                    color: AppTheme.textPrimary)),
            const SizedBox(height: 14),
            _sortTile('Default', 'default', Icons.restore_rounded),
            _sortTile('A → Z', 'az', Icons.sort_by_alpha_rounded),
            _sortTile('Z → A', 'za', Icons.sort_by_alpha_rounded),
            _sortTile('Terbaru', 'newest', Icons.schedule_rounded),
            _sortTile('Rating Tertinggi', 'rating', Icons.star_rounded),
          ],
        ),
      ),
    );
  }

  Widget _sortTile(String label, String mode, IconData icon) {
    return Obx(() {
      final selected = _sc.currentSortMode.value == mode;
      return Container(
        margin: const EdgeInsets.only(bottom: 8),
        decoration: BoxDecoration(
          color: selected
              ? AppTheme.primaryRed.withValues(alpha: 0.14)
              : AppTheme.cardDark,
          borderRadius: BorderRadius.circular(18),
          border: Border.all(
              color: selected
                  ? AppTheme.primaryRed.withValues(alpha: 0.5)
                  : AppTheme.glassBorder),
        ),
        child: ListTile(
          onTap: () => _sc.sortMovies(mode),
          leading: Icon(icon,
              color: selected ? AppTheme.primaryRed : AppTheme.textMuted),
          title: Text(label,
              style: TextStyle(
                  color: selected ? AppTheme.primaryRed : AppTheme.textPrimary,
                  fontWeight: FontWeight.w700)),
          trailing: selected
              ? const Icon(Icons.check_circle_rounded,
                  color: AppTheme.primaryRed)
              : null,
        ),
      );
    });
  }
}
