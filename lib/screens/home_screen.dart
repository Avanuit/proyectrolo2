import 'package:flutter/material.dart';
import '../widgets/info_box.dart';
import '../widgets/quick_action_button.dart';
import '../widgets/progress_card.dart';
import '../widgets/achievements_section.dart';
import '../widgets/scenario_card.dart';
import '../utils/app_colors.dart';
import 'diary_screen.dart';
import 'achievements_screen.dart';
import 'testimonials_screen.dart';
import 'profile_screen.dart';
import '../utils/app_routes.dart';
import '../widgets/help_dialog.dart';

class HomeScreen extends StatefulWidget {
  const HomeScreen({Key? key}) : super(key: key);

  @override
  _HomeScreenState createState() => _HomeScreenState();
}

class _HomeScreenState extends State<HomeScreen> {
  int _selectedIndex = 0;

  final List<Widget> _screens = const [
    HomeContent(),
    DiaryScreen(),
    AchievementsScreen(),
    TestimonialsScreen(),
    ProfileScreen(),
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _openEmotionalRegistration() {
    Navigator.of(context).pushNamed(AppRoutes.emotionalRegistration);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _screens[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        selectedItemColor: AppColors.primary,
        unselectedItemColor: Colors.grey,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.home), label: "Inicio"),
          BottomNavigationBarItem(icon: Icon(Icons.book), label: "Diario"),
          BottomNavigationBarItem(icon: Icon(Icons.emoji_events), label: "Logros"),
          BottomNavigationBarItem(icon: Icon(Icons.forum), label: "Testimonios"),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: "Perfil"),
        ],
      ),
    );
  }
}

class HomeContent extends StatelessWidget {
  const HomeContent({Key? key}) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return SafeArea(
      child: SingleChildScrollView(
        padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // ENCABEZADO
            Container(
              decoration: BoxDecoration(
                gradient: const LinearGradient(
                  colors: [AppColors.primary, AppColors.secondary],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius: BorderRadius.circular(16),
              ),
              padding: const EdgeInsets.all(16),
              child: Row(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text(
                          '¡Hola, Juan!',
                          style: TextStyle(
                            color: Colors.white,
                            fontSize: 20,
                            fontWeight: FontWeight.bold,
                          ),
                        ),
                        SizedBox(height: 4),
                        Text(
                          'Tu bienestar importa',
                          style: TextStyle(
                            color: Colors.white70,
                            fontSize: 14,
                          ),
                        ),
                        SizedBox(height: 12),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 24,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                ],
              ),
            ),

            const SizedBox(height: 12),

            // INFORMACIÓN DE DÍAS SOBRIOS
            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: const [
                InfoBox(title: "Días sobrios", value: "47", icon: Icons.wb_sunny),
                InfoBox(title: "Racha actual", value: "12 días", icon: Icons.local_fire_department),
              ],
            ),

            const SizedBox(height: 20),

            // ACCIONES RÁPIDAS
            const Text(
              'Acciones rápidas',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),

            Row(
              mainAxisAlignment: MainAxisAlignment.spaceEvenly,
              children: [
                QuickActionButton(
                  color: AppColors.success,
                  icon: Icons.favorite,
                  label: 'Registro emocional',
                  onTap: () {
                    Navigator.pushNamed(context, AppRoutes.emotionalRegistration);
                  },
                ),
                QuickActionButton(
                  color: AppColors.danger,
                  icon: Icons.call,
                  label: 'Botón de ayuda',
                  onTap: () async {
                    final result = await showDialog(
                      context: context,
                      builder: (_) => const HelpDialog(),
                    );

                    if (result != null) {
                      String message = "";
                      switch (result) {
                        case "salud":
                          message = "Contactando a un profesional de salud...";
                          break;
                        case "emergencias":
                          message = "Llamando al servicio de emergencias...";
                          break;
                        case "familiar":
                          message = "Contactando a tu familiar (mamá/papá)...";
                          break;
                      }

                      ScaffoldMessenger.of(context).showSnackBar(
                        SnackBar(
                          content: Text(message),
                          backgroundColor: AppColors.primary,
                          behavior: SnackBarBehavior.floating,
                        ),
                      );
                    }
                  },
                ),
              ],
            ),

            const SizedBox(height: 20),

            const ProgressCard(),

            const SizedBox(height: 20),

            const AchievementsSection(),

            const SizedBox(height: 20),

            // TESTIMONIOS DESTACADOS
            const Text(
              'Testimonios destacados',
              style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16),
            ),
            const SizedBox(height: 12),

            _buildTestimonyCard(
              quote:
                  '“Cada día es una nueva oportunidad. No te rindas, yo también estuve ahí y salí adelante.”',
              author: 'Anónimo',
              addictionType: 'Alcohol',
              sobrietyTime: '2 años sobrio',
            ),
            const SizedBox(height: 12),
            _buildTestimonyCard(
              quote:
                  '“Nunca pensé que podría sentirme libre de nuevo. La terapia y el apoyo cambiaron mi vida.”',
              author: 'María P.',
              addictionType: 'Ansiedad',
              sobrietyTime: '8 meses estable',
            ),
            const SizedBox(height: 16),

            Center(
              child: ElevatedButton.icon(
                onPressed: () {
                  Navigator.pushNamed(context, AppRoutes.testimonials);
                },
                icon: const Icon(Icons.arrow_forward, color: Colors.white),
                label: const Text('Ver más testimonios'),
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  padding: const EdgeInsets.symmetric(horizontal: 20, vertical: 12),
                  shape: RoundedRectangleBorder(
                    borderRadius: BorderRadius.circular(12),
                  ),
                ),
              ),
            ),

            const SizedBox(height: 20),

            const ScenarioCard(),
          ],
        ),
      ),
    );
  }

  /// Tarjeta de testimonio destacado
  static Widget _buildTestimonyCard({
    required String quote,
    required String author,
    required String addictionType,
    required String sobrietyTime,
  }) {
    return Container(
      width: double.infinity,
      padding: const EdgeInsets.all(14),
      decoration: BoxDecoration(
        color: const Color(0xFFF9F6FF),
        borderRadius: BorderRadius.circular(12),
        border: Border.all(color: AppColors.primary.withOpacity(0.15)),
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            quote,
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: Colors.black87,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '- $author • $addictionType • $sobrietyTime',
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: Colors.black54,
              fontSize: 13,
            ),
          ),
        ],
      ),
    );
  }
}
