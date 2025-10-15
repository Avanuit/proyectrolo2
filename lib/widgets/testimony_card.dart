import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class TestimonyCard extends StatelessWidget {
  final Map<String, dynamic> data;
  final bool isFeatured;

  const TestimonyCard({
    Key? key,
    required this.data,
    this.isFeatured = false,
  }) : super(key: key);

  @override
  Widget build(BuildContext context) {
    final text = data['text'] ?? '';
    final author = data['author'] ?? 'Anónimo';
    final addiction = data['addiction'] ?? 'Adicción no especificada';
    final timeSober = data['timeSober'] ?? '';
    final reactions = data['reactions'] ?? 0;

    return Container(
      padding: const EdgeInsets.all(16),
      decoration: BoxDecoration(
        color: isFeatured ? Colors.purple.shade50 : Colors.white,
        borderRadius: BorderRadius.circular(12),
        boxShadow: [
          BoxShadow(
            color: Colors.black.withOpacity(0.05),
            blurRadius: 6,
            offset: const Offset(0, 3),
          ),
        ],
      ),
      child: Column(
        crossAxisAlignment: CrossAxisAlignment.start,
        children: [
          Text(
            '"$text"',
            style: const TextStyle(
              fontStyle: FontStyle.italic,
              color: Colors.black87,
              fontSize: 14,
            ),
          ),
          const SizedBox(height: 8),
          Text(
            '- $author • $addiction • $timeSober',
            style: const TextStyle(
              color: Colors.black54,
              fontSize: 13,
              fontStyle: FontStyle.italic,
            ),
          ),
          const SizedBox(height: 6),
          Row(
            mainAxisAlignment: MainAxisAlignment.end,
            children: [
              const Icon(Icons.favorite, size: 16, color: Colors.pink),
              const SizedBox(width: 4),
              Text('$reactions'),
            ],
          )
        ],
      ),
    );
  }
}
