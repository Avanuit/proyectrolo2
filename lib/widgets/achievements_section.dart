import 'package:flutter/material.dart';

class AchievementsSection extends StatelessWidget {
  const AchievementsSection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        const Text('Logros recientes',
            style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
        const SizedBox(height: 8),
        Column(
          children: const [
            _AchievementTile(
                icon: Icons.military_tech,
                color: Colors.orange,
                title: 'Primera semana',
                subtitle: '7 días consecutivos'),
            _AchievementTile(
                icon: Icons.star,
                color: Colors.purple,
                title: 'Registro constante',
                subtitle: '10 días registrando emociones'),
          ],
        )
      ],
    );
  }
}

class _AchievementTile extends StatelessWidget {
  final IconData icon;
  final Color color;
  final String title;
  final String subtitle;

  const _AchievementTile({
    required this.icon,
    required this.color,
    required this.title,
    required this.subtitle,
  });

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.symmetric(vertical: 6),
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      child: ListTile(
        leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
        title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
        subtitle: Text(subtitle),
      ),
    );
  }
}
