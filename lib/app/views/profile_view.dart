import 'package:flutter/material.dart';
import 'package:get/get.dart';
import '../controllers/loved_controller.dart';
import '../controllers/main_controller.dart';
import '../controllers/profile_controller.dart';
import '../theme/app_theme.dart';

class ProfileView extends StatelessWidget {
  const ProfileView({super.key});

  static const Color redColor = Color(0xFFAB1509);

  @override
  Widget build(BuildContext context) {
    final ProfileController pc = Get.find<ProfileController>();
    final LovedController lc = Get.find<LovedController>();

    return Scaffold(
      backgroundColor: AppTheme.scaffoldBg,
      appBar: AppBar(
        title:
            const Text('Profil', style: TextStyle(fontWeight: FontWeight.bold)),
        centerTitle: true,
        backgroundColor: AppTheme.scaffoldBg,
        foregroundColor: AppTheme.textPrimary,
        elevation: 0,
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(20),
        child: Column(
          children: [
            const SizedBox(height: 12),
            // Avatar + info
            Container(
              padding: const EdgeInsets.all(4),
              decoration: BoxDecoration(
                shape: BoxShape.circle,
                border: Border.all(color: redColor, width: 2),
              ),
              child: CircleAvatar(
                radius: 48,
                backgroundColor: AppTheme.cardDark,
                child: Text(
                  pc.userInitials,
                  style: const TextStyle(
                    color: AppTheme.primaryCream,
                    fontSize: 32,
                    fontWeight: FontWeight.bold,
                  ),
                ),
              ),
            ),
            const SizedBox(height: 14),
            Text(
              pc.userEmail.split('@').first,
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 20,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 4),
            Text(
              pc.userEmail,
              style: const TextStyle(color: AppTheme.textMuted, fontSize: 13),
            ),
            const SizedBox(height: 8),
            Container(
              padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 4),
              decoration: BoxDecoration(
                color: redColor.withValues(alpha: 0.15),
                borderRadius: BorderRadius.circular(999),
                border: Border.all(color: redColor.withValues(alpha: 0.4)),
              ),
              child: Text(
                pc.roleDisplayName,
                style: const TextStyle(
                  color: redColor,
                  fontSize: 12,
                  fontWeight: FontWeight.w700,
                ),
              ),
            ),
            const SizedBox(height: 24),
            // Stats row
            Obx(() => Row(
                  children: [
                    _statCard('Favorit', '${lc.watchlist.length}',
                        Icons.favorite_rounded),
                    const SizedBox(width: 12),
                    _statCard('Genre', pc.userStats['favoriteGenre'],
                        Icons.category_rounded),
                    const SizedBox(width: 12),
                    _statCard(
                      'Avg Rating',
                      (pc.userStats['averageRating'] as double) == 0.0
                          ? '-'
                          : (pc.userStats['averageRating'] as double)
                              .toStringAsFixed(1),
                      Icons.star_rounded,
                    ),
                  ],
                )),
            const SizedBox(height: 24),
            // Menu
            _menuItem(
              icon: Icons.favorite_border,
              title: 'Film Favorit',
              subtitle: Obx(() => Text(
                    '${lc.watchlist.length} film tersimpan',
                    style: const TextStyle(
                        color: AppTheme.textMuted, fontSize: 12),
                  )),
              onTap: () => Get.find<MainController>().changeTab(2),
            ),
            _menuItem(
              icon: Icons.calendar_today_outlined,
              title: 'Bergabung Sejak',
              subtitle: Text(
                pc.accountCreatedDate,
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
              ),
              onTap: null,
            ),
            _menuItem(
              icon: Icons.access_time_rounded,
              title: 'Login Terakhir',
              subtitle: Text(
                pc.lastSignInDate,
                style: const TextStyle(color: AppTheme.textMuted, fontSize: 12),
              ),
              onTap: null,
            ),
            const SizedBox(height: 24),
            SizedBox(
              width: double.infinity,
              height: 50,
              child: ElevatedButton.icon(
                onPressed: () => Get.defaultDialog(
                  backgroundColor: AppTheme.cardDark,
                  title: 'Logout',
                  titleStyle: const TextStyle(
                      color: AppTheme.textPrimary, fontWeight: FontWeight.bold),
                  middleText: 'Apakah kamu yakin ingin keluar?',
                  middleTextStyle: const TextStyle(color: AppTheme.textMuted),
                  textCancel: 'Batal',
                  textConfirm: 'Keluar',
                  cancelTextColor: AppTheme.textPrimary,
                  confirmTextColor: Colors.white,
                  buttonColor: redColor,
                  onConfirm: () => pc.logout(),
                ),
                icon: const Icon(Icons.logout),
                label: const Text('Logout',
                    style: TextStyle(fontWeight: FontWeight.bold)),
                style: ElevatedButton.styleFrom(
                  backgroundColor: redColor,
                  foregroundColor: Colors.white,
                  elevation: 0,
                  shape: RoundedRectangleBorder(
                      borderRadius: BorderRadius.circular(14)),
                ),
              ),
            ),
            const SizedBox(height: 100),
          ],
        ),
      ),
    );
  }

  Widget _statCard(String label, dynamic value, IconData icon) {
    return Expanded(
      child: Container(
        padding: const EdgeInsets.symmetric(vertical: 14),
        decoration: BoxDecoration(
          color: AppTheme.cardDark,
          borderRadius: BorderRadius.circular(16),
          border: Border.all(color: AppTheme.glassBorder),
        ),
        child: Column(
          children: [
            Icon(icon, color: redColor, size: 20),
            const SizedBox(height: 6),
            Text(
              value.toString(),
              style: const TextStyle(
                color: AppTheme.textPrimary,
                fontSize: 16,
                fontWeight: FontWeight.bold,
              ),
            ),
            const SizedBox(height: 2),
            Text(label,
                style:
                    const TextStyle(color: AppTheme.textMuted, fontSize: 11)),
          ],
        ),
      ),
    );
  }

  Widget _menuItem({
    required IconData icon,
    required String title,
    required Widget subtitle,
    required VoidCallback? onTap,
  }) {
    return Container(
      margin: const EdgeInsets.only(bottom: 10),
      decoration: BoxDecoration(
        color: AppTheme.cardDark,
        borderRadius: BorderRadius.circular(14),
        border: Border.all(color: AppTheme.glassBorder),
      ),
      child: ListTile(
        onTap: onTap,
        leading: Icon(icon, color: redColor),
        title: Text(title,
            style: const TextStyle(
                color: AppTheme.textPrimary, fontWeight: FontWeight.w500)),
        subtitle: subtitle,
        trailing: onTap != null
            ? const Icon(Icons.chevron_right, color: AppTheme.textMuted)
            : null,
      ),
    );
  }
}
