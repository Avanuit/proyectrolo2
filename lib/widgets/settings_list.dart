import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class SettingsList extends StatelessWidget {
  final VoidCallback onOpenAccountSettings;
  final VoidCallback onOpenPrivacy;
  final VoidCallback onOpenNotifications;
  final VoidCallback onLogout;

  const SettingsList({
    Key? key,
    required this.onOpenAccountSettings,
    required this.onOpenPrivacy,
    required this.onOpenNotifications,
    required this.onLogout,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Column(
      children: [
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          elevation: 1,
          child: Column(
            children: [
              ListTile(
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.primary.withOpacity(0.12),
                  child: const Icon(Icons.settings, color: AppColors.primary),
                ),
                title: const Text('Configuración de cuenta'),
                trailing: const Icon(Icons.chevron_right),
                onTap: onOpenAccountSettings,
              ),
              const Divider(height: 1),
              ListTile(
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.secondary.withOpacity(0.12), // <-- ajustado
                  child: const Icon(Icons.lock, color: AppColors.secondary),
                ),
                title: const Text('Privacidad y seguridad'),
                trailing: const Icon(Icons.chevron_right),
                onTap: onOpenPrivacy,
              ),
              const Divider(height: 1),
              ListTile(
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.success.withOpacity(0.12),
                  child: const Icon(Icons.notifications, color: AppColors.success),
                ),
                title: const Text('Notificaciones'),
                trailing: const Icon(Icons.chevron_right),
                onTap: onOpenNotifications,
              ),
              const Divider(height: 1),
              ListTile(
                leading: CircleAvatar(
                  radius: 18,
                  backgroundColor: AppColors.danger.withOpacity(0.12),
                  child: const Icon(Icons.logout, color: AppColors.danger),
                ),
                title: const Text('Cerrar sesión', style: TextStyle(color: Colors.red)),
                trailing: const Icon(Icons.chevron_right, color: Colors.red),
                onTap: onLogout,
              ),
            ],
          ),
        ),
      ],
    );
  }
}
