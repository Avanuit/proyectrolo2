import 'package:flutter/material.dart';
import 'utils/app_colors.dart';
import 'utils/app_routes.dart';

// Pantallas principales
import 'screens/home_screen.dart';
import 'screens/diary_screen.dart';
import 'screens/achievements_screen.dart';
import 'screens/testimonials_screen.dart';
import 'screens/profile_screen.dart';

// Pantallas adicionales
import 'screens/emotional_registration_screen.dart';

void main() {
  runApp(const BienestarApp());
}

class BienestarApp extends StatelessWidget {
  const BienestarApp({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Bienestar Emocional',
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        scaffoldBackgroundColor: Colors.white,
        primaryColor: AppColors.primary,
        colorScheme: ColorScheme.fromSeed(
          seedColor: AppColors.primary,
          secondary: AppColors.secondary,
        ),
        useMaterial3: true,
        fontFamily: 'Poppins',
        elevatedButtonTheme: ElevatedButtonThemeData(
          style: ElevatedButton.styleFrom(
            backgroundColor: AppColors.primary,
            foregroundColor: Colors.white,
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
          ),
        ),
      ),

      // Pantalla inicial
      initialRoute: AppRoutes.home,

      routes: {
        AppRoutes.home: (context) => const HomeScreen(),
        AppRoutes.diary: (context) => const DiaryScreen(),
        AppRoutes.achievements: (context) => const AchievementsScreen(),
        AppRoutes.testimonials: (context) => const TestimonialsScreen(),
        AppRoutes.profile: (context) => const ProfileScreen(),
        AppRoutes.emotionalRegistration: (context) =>
            const EmotionalRegistrationScreen(),
      },
    );
  }
}
