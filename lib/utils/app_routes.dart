import 'package:flutter/material.dart';
import '../screens/home_screen.dart';
import '../screens/diary_screen.dart';
import '../screens/achievements_screen.dart';
import '../screens/testimonials_screen.dart';
import '../screens/profile_screen.dart';
import '../screens/emotional_registration_screen.dart';

class AppRoutes {
  static const String home = '/';
  static const String diary = '/diary';
  static const String achievements = '/achievements';
  static const String testimonials = '/testimonials';
  static const String profile = '/profile';
  static const String emotionalRegistration = '/emotional-registration';
  

  static Map<String, WidgetBuilder> routes = {
    home: (context) => HomeScreen(),
    diary: (context) => const DiaryScreen(),
    achievements: (context) => const AchievementsScreen(),
    testimonials: (context) => const TestimonialsScreen(),
    profile: (context) => const ProfileScreen(),
    emotionalRegistration: (context) => const EmotionalRegistrationScreen(),
  };
}
