import 'package:flutter/material.dart';

class TestimonySection extends StatelessWidget {
  const TestimonySection();

  @override
  Widget build(BuildContext context) {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Row(
          mainAxisAlignment: MainAxisAlignment.spaceBetween,
          children: const [
            Text('Testimonios',
                style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
            Text('Ver todos',
                style: TextStyle(color: Colors.blueAccent, fontSize: 14)),
          ],
        ),
        const SizedBox(height: 8),
        Card(
          shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
          child: const Padding(
            padding: EdgeInsets.all(12),
            child: Text(
              '"Cada día es una nueva oportunidad. No te rindas, yo también estuve ahí y salí adelante."\n\n- Anónimo • Alcohol • 2 años sobrio',
              style: TextStyle(color: Colors.black87, fontStyle: FontStyle.italic),
            ),
          ),
        ),
      ],
    );
  }
}
