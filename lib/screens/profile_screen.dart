// lib/screens/profile_screen.dart

import 'package:flutter/material.dart';
import '../utils/app_colors.dart';
import '../widgets/profile_info_card.dart';
import '../widgets/wellbeing_card.dart';
import '../widgets/settings_list.dart';

class ProfileScreen extends StatelessWidget {
  const ProfileScreen({Key? key}) : super(key: key);

  final Map<String, dynamic> _userSample = const {
    'name': 'Juan Pérez Martínez',
    'age': 28,
    'email': 'juan.perez@email.com',
    'avatar': 'assets/profile.jpg',
    'progressPercent': 0.78,
    'consecutiveDays': 15,
    'level': 'Equilibrado',
    'achievementsCount': 8,
  };

  @override
  Widget build(BuildContext context) {
    final user = _userSample;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: SingleChildScrollView(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              // HEADER with gradient background and avatar
              Container(
                padding: const EdgeInsets.symmetric(vertical: 20),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(16),
                ),
                child: Column(
                  children: [
                    CircleAvatar(
                      radius: 40,
                      backgroundImage: AssetImage(user['avatar'] as String),
                    ),
                    const SizedBox(height: 12),
                    Text(
                      'Hola, ${user['name'].toString().split(' ').first}',
                      style: const TextStyle(
                          color: Colors.white,
                          fontSize: 20,
                          fontWeight: FontWeight.bold),
                    ),
                    const SizedBox(height: 6),
                    const Text(
                      'Tu progreso emocional importa',
                      style: TextStyle(color: Colors.white70),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 18),

              // Profile info card
              ProfileInfoCard(
                fullName: user['name'],
                age: user['age'],
                email: user['email'],
                avatarAsset: user['avatar'],
                onEdit: () async {
                  // placeholder: abrir modal de edición (puedes reemplazar con tu pantalla)
                  final result = await showDialog<Map<String, String>>(
                    context: context,
                    builder: (ctx) {
                      final nameController =
                          TextEditingController(text: user['name'] as String);
                      final emailController =
                          TextEditingController(text: user['email'] as String);
                      return AlertDialog(
                        title: const Text('Editar perfil'),
                        content: Column(
                          mainAxisSize: MainAxisSize.min,
                          children: [
                            TextField(
                              controller: nameController,
                              decoration: const InputDecoration(labelText: 'Nombre completo'),
                            ),
                            TextField(
                              controller: emailController,
                              decoration: const InputDecoration(labelText: 'Correo electrónico'),
                            ),
                          ],
                        ),
                        actions: [
                          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cancelar')),
                          ElevatedButton(
                            onPressed: () {
                              Navigator.of(ctx).pop({
                                'name': nameController.text.trim(),
                                'email': emailController.text.trim(),
                              });
                            },
                            child: const Text('Guardar'),
                          ),
                        ],
                      );
                    },
                  );

                  if (result != null) {
                    // TODO: persistir cambios en el backend / provider
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Perfil actualizado (simulado)')),
                    );
                  }
                },
              ),

              const SizedBox(height: 14),

              // Wellbeing card
              WellbeingCard(
                progress: (user['progressPercent'] as double),
                consecutiveDays: user['consecutiveDays'] as int,
                level: user['level'] as String,
                achievementsCount: user['achievementsCount'] as int,
              ),

              const SizedBox(height: 16),

              // Settings list
              SettingsList(
                onLogout: () async {
                  final confirm = await showDialog<bool>(
                    context: context,
                    builder: (ctx) => AlertDialog(
                      title: const Text('Cerrar sesión'),
                      content: const Text('¿Estás seguro que deseas cerrar sesión?'),
                      actions: [
                        TextButton(onPressed: () => Navigator.of(ctx).pop(false), child: const Text('Cancelar')),
                        ElevatedButton(onPressed: () => Navigator.of(ctx).pop(true), child: const Text('Cerrar sesión')),
                      ],
                    ),
                  );

                  if (confirm == true) {
                    // TODO: ejecutar logout real
                    ScaffoldMessenger.of(context).showSnackBar(
                      const SnackBar(content: Text('Sesión cerrada (simulado)')),
                    );
                  }
                },
                onOpenAccountSettings: () {
                  // TODO: navegar a ajustes de cuenta
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Abrir Configuración de cuenta (simulado)')),
                  );
                },
                onOpenPrivacy: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Abrir Privacidad y seguridad (simulado)')),
                  );
                },
                onOpenNotifications: () {
                  ScaffoldMessenger.of(context).showSnackBar(
                    const SnackBar(content: Text('Abrir Notificaciones (simulado)')),
                  );
                },
              ),
            ],
          ),
        ),
      ),
    );
  }
}
