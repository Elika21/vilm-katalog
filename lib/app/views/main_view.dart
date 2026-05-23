import 'dart:ui';
import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/main_controller.dart';
import '../theme/app_theme.dart';
import 'home_view.dart';
import 'loved_view.dart';
import 'profile_view.dart';
import 'search_view.dart';

class MainView extends StatelessWidget {
  MainView({super.key});

  final MainController _mainController = Get.find<MainController>();

  final List<Widget> _pages = [
    const HomeView(),
    const SearchView(),
    const LovedView(),
    const ProfileView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      extendBody: true,
      body: Obx(
        () => IndexedStack(
          index: _mainController.selectedIndex.value,
          children: _pages,
        ),
      ),
      bottomNavigationBar: _bottomNavigation(),
    );
  }

  Widget _bottomNavigation() {
    final items = [
      (Icons.home_rounded, 'Home'),
      (Icons.search_rounded, 'Cari'),
      (Icons.favorite_rounded, 'Favorit'),
      (Icons.person_rounded, 'Profil'),
    ];

    return Obx(() {
      return Container(
        margin: const EdgeInsets.fromLTRB(18, 0, 18, 18),
        child: ClipRRect(
          borderRadius: BorderRadius.circular(28),
          child: BackdropFilter(
            filter: ImageFilter.blur(sigmaX: 16, sigmaY: 16),
            child: Container(
              padding: const EdgeInsets.symmetric(horizontal: 10, vertical: 10),
              decoration: BoxDecoration(
                color: AppTheme.surfaceDark.withValues(alpha: 0.86),
                border: Border.all(color: AppTheme.glassBorder),
                borderRadius: BorderRadius.circular(28),
                boxShadow: [
                  BoxShadow(
                    color: Colors.black.withValues(alpha: 0.28),
                    blurRadius: 28,
                    offset: const Offset(0, 14),
                  ),
                ],
              ),
              child: SafeArea(
                top: false,
                child: Row(
                  children: List.generate(items.length, (index) {
                    final selected =
                        _mainController.selectedIndex.value == index;
                    return Expanded(
                      child: InkWell(
                        borderRadius: BorderRadius.circular(22),
                        onTap: () => _mainController.changeTab(index),
                        child: AnimatedContainer(
                          duration: const Duration(milliseconds: 220),
                          curve: Curves.easeOut,
                          padding: const EdgeInsets.symmetric(vertical: 12),
                          decoration: BoxDecoration(
                            gradient: selected ? AppTheme.accentGradient : null,
                            borderRadius: BorderRadius.circular(22),
                          ),
                          child: Column(
                            mainAxisSize: MainAxisSize.min,
                            children: [
                              Icon(
                                items[index].$1,
                                color: selected
                                    ? Colors.white
                                    : AppTheme.textMuted,
                                size: 24,
                              ),
                              const SizedBox(height: 3),
                              Text(
                                items[index].$2,
                                maxLines: 1,
                                style: TextStyle(
                                  color: selected
                                      ? Colors.white
                                      : AppTheme.textMuted,
                                  fontSize: 11,
                                  fontWeight: selected
                                      ? FontWeight.w700
                                      : FontWeight.w500,
                                ),
                              ),
                            ],
                          ),
                        ),
                      ),
                    );
                  }),
                ),
              ),
            ),
          ),
        ),
      );
    });
  }
}
