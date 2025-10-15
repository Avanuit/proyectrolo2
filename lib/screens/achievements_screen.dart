import 'package:flutter/material.dart';
import '../widgets/achievement_card.dart';
import '../widgets/wellbeing_chart.dart';

class AchievementsScreen extends StatelessWidget {
  const AchievementsScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      backgroundColor: Colors.grey[100],
      appBar: AppBar(
        automaticallyImplyLeading: false,
        title: const Text(
          'Mis Logros',
          style: TextStyle(fontWeight: FontWeight.bold),
        ),
        backgroundColor: const Color(0xFF6C63FF),
        foregroundColor: Colors.white,
        actions: const [
          Padding(
            padding: EdgeInsets.only(right: 16.0),
            child: Icon(Icons.emoji_events_rounded, color: Colors.white),
          ),
        ],
      ),
      body: SingleChildScrollView(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            // Nivel de progreso
            Container(
              padding: const EdgeInsets.all(20),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(20),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 8,
                    offset: const Offset(0, 3),
                  ),
                ],
              ),
              child: Row(
                children: [
                  const Icon(Icons.self_improvement, color: Colors.green, size: 40),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.start,
                      children: const [
                        Text("Nivel 3: Equilibrado",
                            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                        SizedBox(height: 4),
                        Text("2,450 / 3,000 XP"),
                        Text("Has completado 75% de tus metas emocionales esta semana"),
                      ],
                    ),
                  ),
                  Stack(
                    alignment: Alignment.center,
                    children: [
                      SizedBox(
                        height: 60,
                        width: 60,
                        child: CircularProgressIndicator(
                          value: 0.75,
                          color: Color(0xFF6C63FF),
                          backgroundColor: Colors.grey[200],
                          strokeWidth: 6,
                        ),
                      ),
                      const Text("75%", style: TextStyle(fontWeight: FontWeight.bold)),
                    ],
                  )
                ],
              ),
            ),
            const SizedBox(height: 24),

            const Text("Logros desbloqueados",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),

            const SizedBox(height: 16),
            Wrap(
              spacing: 12,
              runSpacing: 12,
              children: const [
                AchievementCard(
                  title: "Día de Calma",
                  subtitle: "Registra paz interior",
                  date: "Hace 2 días",
                  icon: Icons.spa_rounded,
                  active: true,
                ),
                AchievementCard(
                  title: "Semana Positiva",
                  subtitle: "7 días consecutivos feliz",
                  date: "Hace 1 semana",
                  icon: Icons.wb_sunny_rounded,
                  active: true,
                ),
                AchievementCard(
                  title: "Madrugador",
                  subtitle: "5 registros matutinos",
                  date: "Hace 3 días",
                  icon: Icons.alarm_rounded,
                  active: true,
                ),
                AchievementCard(
                  title: "Mes Completo",
                  subtitle: "30 días de registro",
                  date: "15/30 días",
                  icon: Icons.calendar_today,
                  active: false,
                ),
                AchievementCard(
                  title: "Resistente",
                  subtitle: "Superaste un día difícil",
                  date: "Hace 4 días",
                  icon: Icons.fitness_center_rounded,
                  active: true,
                ),
                AchievementCard(
                  title: "Maestro Zen",
                  subtitle: "50 días de meditación",
                  date: "12/50 días",
                  icon: Icons.self_improvement_outlined,
                  active: false,
                ),
              ],
            ),

            const SizedBox(height: 32),
            const Text("Estadísticas de bienestar",
                style: TextStyle(fontSize: 18, fontWeight: FontWeight.bold)),
            const SizedBox(height: 12),

            const WellbeingChart(),

            const SizedBox(height: 20),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: Colors.white,
                borderRadius: BorderRadius.circular(16),
                boxShadow: [
                  BoxShadow(
                    color: Colors.grey.shade300,
                    blurRadius: 6,
                    offset: const Offset(0, 2),
                  ),
                ],
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: const [
                  Text("Promedio de bienestar",
                      style: TextStyle(fontSize: 16, fontWeight: FontWeight.bold)),
                  SizedBox(height: 4),
                  Text("7.5/10",
                      style: TextStyle(
                          fontSize: 24,
                          fontWeight: FontWeight.bold,
                          color: Color(0xFF6C63FF))),
                  Text("+12% esta semana",
                      style: TextStyle(color: Colors.green, fontWeight: FontWeight.w500)),
                ],
              ),
            ),

            const SizedBox(height: 28),
            Container(
              padding: const EdgeInsets.all(16),
              decoration: BoxDecoration(
                color: const Color(0xFFF5E8FF),
                borderRadius: BorderRadius.circular(16),
              ),
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text("Mensaje motivacional 💜",
                      style: TextStyle(
                          fontSize: 16, fontWeight: FontWeight.bold, color: Color(0xFF6C63FF))),
                  const SizedBox(height: 8),
                  const Text(
                    "“Sigue así, cada día estás construyendo una versión más fuerte y consciente de ti 💪”",
                    style: TextStyle(fontSize: 14),
                  ),
                  const SizedBox(height: 16),
                  ElevatedButton(
                    onPressed: () {},
                    style: ElevatedButton.styleFrom(
                      backgroundColor: const Color(0xFF6C63FF),
                      minimumSize: const Size(double.infinity, 48),
                      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                    ),
                    child: const Text("Ver consejos personalizados"),
                  ),
                ],
              ),
            ),
          ],
        ),
      ),
    );
  }
}
