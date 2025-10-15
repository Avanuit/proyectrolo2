import 'package:flutter/material.dart';
import 'package:percent_indicator/circular_percent_indicator.dart';
import '../utils/app_colors.dart';

class WellbeingCard extends StatelessWidget {
  final double progress; // 0..1
  final int consecutiveDays;
  final String level;
  final int achievementsCount;

  const WellbeingCard({
    Key? key,
    required this.progress,
    required this.consecutiveDays,
    required this.level,
    required this.achievementsCount,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final percent = (progress * 100).round();
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.all(14),
        child: Row(
          children: [
            CircularPercentIndicator(
              radius: 54,
              lineWidth: 8,
              percent: progress.clamp(0.0, 1.0),
              center: Text('$percent%', style: const TextStyle(fontWeight: FontWeight.bold)),
              progressColor: AppColors.primary,
              backgroundColor: Colors.grey.shade200,
              circularStrokeCap: CircularStrokeCap.round,
            ),
            const SizedBox(width: 14),
            Expanded(
              child: Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  const Text('Mi Bienestar Emocional', style: TextStyle(fontWeight: FontWeight.bold)),
                  const SizedBox(height: 8),
                  Row(
                    children: [
                      _metricItem('Días\nconsecutivos', '$consecutiveDays'),
                      const SizedBox(width: 12),
                      _metricItem('Nivel\nactual', level),
                      const SizedBox(width: 12),
                      _metricItem('Logros\nobtenidos', '$achievementsCount'),
                    ],
                  ),
                ],
              ),
            )
          ],
        ),
      ),
    );
  }

  Widget _metricItem(String title, String value) {
    return Expanded(
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(title, style: const TextStyle(fontSize: 12, color: Colors.black54)),
          const SizedBox(height: 4),
          Text(value, style: const TextStyle(fontWeight: FontWeight.bold)),
        ],
      ),
    );
  }
}
