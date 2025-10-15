import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class ProfileInfoCard extends StatelessWidget {
  final String fullName;
  final int age;
  final String email;
  final String avatarAsset;
  final VoidCallback? onEdit;

  const ProfileInfoCard({
    Key? key,
    required this.fullName,
    required this.age,
    required this.email,
    required this.avatarAsset,
    this.onEdit,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    return Card(
      shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
      elevation: 2,
      child: Padding(
        padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 16),
        child: Column(
          children: [
            Row(
              children: [
                CircleAvatar(radius: 28, backgroundImage: AssetImage(avatarAsset)),
                const SizedBox(width: 12),
                Expanded(
                  child: Column(
                    crossAxisAlignment: CrossAxisAlignment.start,
                    children: [
                      Text(fullName, style: const TextStyle(fontWeight: FontWeight.bold)),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.cake, size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text('$age años', style: const TextStyle(color: Colors.black54)),
                        ],
                      ),
                      const SizedBox(height: 4),
                      Row(
                        children: [
                          const Icon(Icons.email, size: 16, color: Colors.grey),
                          const SizedBox(width: 6),
                          Text(email, style: const TextStyle(color: Colors.black54)),
                        ],
                      ),
                    ],
                  ),
                ),
              ],
            ),
            const SizedBox(height: 12),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton(
                onPressed: onEdit,
                style: ElevatedButton.styleFrom(
                  backgroundColor: AppColors.primary,
                  shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(10)),
                ),
                child: const Text('Editar perfil'),
              ),
            ),
          ],
        ),
      ),
    );
  }
}
