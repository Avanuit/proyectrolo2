import 'package:flutter/material.dart';

class HelpDialog extends StatelessWidget {
  const HelpDialog({super.key});

  @override
  Widget build(BuildContext context) {
    return AlertDialog(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(20)),
      title: const Text("¿Con quién deseas contactar?"),
      content: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          _HelpOption(
            icon: Icons.local_hospital_rounded,
            title: "Profesional de salud",
            color: Colors.blue,
            onTap: () => Navigator.pop(context, "salud"),
          ),
          _HelpOption(
            icon: Icons.warning_amber_rounded,
            title: "Servicio de emergencias",
            color: Colors.red,
            onTap: () => Navigator.pop(context, "emergencias"),
          ),
          _HelpOption(
            icon: Icons.family_restroom_rounded,
            title: "Familiar (Mamá o Papá)",
            color: Colors.green,
            onTap: () => Navigator.pop(context, "familiar"),
          ),
        ],
      ),
    );
  }
}

class _HelpOption extends StatelessWidget {
  final IconData icon;
  final String title;
  final Color color;
  final VoidCallback onTap;

  const _HelpOption({
    required this.icon,
    required this.title,
    required this.color,
    required this.onTap,
  });

  @override
  Widget build(BuildContext context) {
    return ListTile(
      leading: CircleAvatar(backgroundColor: color.withOpacity(0.1), child: Icon(icon, color: color)),
      title: Text(title, style: const TextStyle(fontWeight: FontWeight.bold)),
      onTap: onTap,
    );
  }
}
