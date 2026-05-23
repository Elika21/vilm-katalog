import 'package:flutter/material.dart';
import 'package:flutter/services.dart';
import 'package:get/get.dart';
import 'package:supabase_flutter/supabase_flutter.dart';
import 'app/theme/app_theme.dart';
import 'app/routes/app_routes.dart';
import 'app/services/supabase_service.dart';
import 'app/services/movie_provider.dart';
import 'app/utils/constants.dart';
// Import Controllers
import 'app/controllers/auth_controller.dart';
import 'app/controllers/movie_controller.dart';
import 'app/controllers/main_controller.dart';
import 'app/controllers/home_controller.dart';
import 'app/controllers/loved_controller.dart';
import 'app/controllers/search_controller.dart' as app;
import 'app/controllers/profile_controller.dart';

void main() async {
  WidgetsFlutterBinding.ensureInitialized();

  // System UI overlay style
  SystemChrome.setSystemUIOverlayStyle(
    const SystemUiOverlayStyle(
      statusBarColor: Colors.transparent,
      statusBarIconBrightness: Brightness.light,
      systemNavigationBarColor: AppTheme.surfaceDark,
      systemNavigationBarIconBrightness: Brightness.light,
    ),
  );

  // Initialize Supabase
  await Supabase.initialize(
    url: AppConstants.supabaseUrl,
    anonKey: AppConstants.supabaseAnonKey,
  );

  // Initialize Controllers (MVC Pattern - Manual Initialization)
  _initializeControllers();

  runApp(const CineLogApp());
}

/// Initialize all controllers manually (MVC Pattern)
void _initializeControllers() {
  // Services
  Get.put(MovieProvider(), permanent: true);

  // Core Controllers
  Get.put(AuthController(), permanent: true);
  Get.put(MovieController(), permanent: true);
  Get.put(MainController(), permanent: true);

  // View Controllers
  Get.put(HomeController(), permanent: true);
  Get.put(LovedController(), permanent: true);
  Get.put(app.SearchController(), permanent: true);
  Get.put(ProfileController(), permanent: true);
}

class CineLogApp extends StatelessWidget {
  const CineLogApp({super.key});

  @override
  Widget build(BuildContext context) {
    return GetMaterialApp(
      title: AppConstants.appName,
      debugShowCheckedModeBanner: false,
      theme: AppTheme.darkTheme,
      initialRoute:
          SupabaseService.isLoggedIn ? AppRoutes.home : AppRoutes.login,
      getPages: AppRoutes.pages,
      defaultTransition: Transition.fadeIn,
    );
  }
}
