import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../utils/app_colors.dart';
import '../widgets/testimony_card.dart';
import '../widgets/add_testimony_modal.dart';

class TestimonialsScreen extends StatefulWidget {
  const TestimonialsScreen({Key? key}) : super(key: key);

  @override
  State<TestimonialsScreen> createState() => _TestimonialsScreenState();
}

class _TestimonialsScreenState extends State<TestimonialsScreen> {
  final TextEditingController _searchController = TextEditingController();

  final List<Map<String, dynamic>> _testimonies = [
    {
      'author': 'Anónimo',
      'text':
          'Cada día es una nueva oportunidad. No te rindas, yo también estuve ahí y salí adelante.',
      'addiction': 'Alcohol',
      'timeSober': '2 años sobrio',
      'reactions': 102,
      'highlight': true,
      'time': 'Hace 1 día'
    },
    {
      'author': 'María C.',
      'text':
          'Después de 6 meses luchando con la ansiedad, encontré mi fuerza interior. Cada día es una victoria pequeña pero significativa.',
      'addiction': 'Ansiedad',
      'timeSober': '6 meses estable',
      'reactions': 127,
      'time': 'Hace 3 días'
    },
    {
      'author': 'Luis M.',
      'text':
          'Mi familia notó el cambio. Después de 2 meses trabajando en mí mismo, las relaciones han mejorado muchísimo.',
      'addiction': 'Depresión',
      'timeSober': '2 meses en proceso',
      'reactions': 67,
      'time': 'Hace 1 semana'
    },
    {
      'author': 'Sofía R.',
      'text':
          'Encontré mi pasión por la pintura durante mi recuperación. El arte se convirtió en mi forma de expresar emociones.',
      'addiction': 'Autolesión',
      'timeSober': '3 meses libre',
      'reactions': 52,
      'time': 'Hace 2 días'
    },
  ];

  List<Map<String, dynamic>> get _filtered {
    final q = _searchController.text.trim().toLowerCase();
    if (q.isEmpty) return _testimonies;
    return _testimonies.where((t) {
      final author = (t['author'] ?? '').toString().toLowerCase();
      final text = (t['text'] ?? '').toString().toLowerCase();
      final addiction = (t['addiction'] ?? '').toString().toLowerCase();
      return author.contains(q) || text.contains(q) || addiction.contains(q);
    }).toList();
  }

  @override
  Widget build(BuildContext context) {
    final list = _filtered;
    final highlighted =
        list.firstWhere((t) => t['highlight'] == true, orElse: () => {});
    final others = list.where((t) => t != highlighted).toList();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 10),
          child: Column(
            children: [
              _buildHeader(),
              const SizedBox(height: 16),
              if (highlighted.isNotEmpty)
                TestimonyCard(
                  data: highlighted,
                  isFeatured: true,
                ),
              const SizedBox(height: 12),
              Expanded(
                child: ListView.builder(
                  itemCount: others.length,
                  itemBuilder: (context, index) {
                    final t = others[index];
                    return Padding(
                      padding: const EdgeInsets.only(bottom: 8.0),
                      child: TestimonyCard(data: t),
                    );
                  },
                ),
              ),
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        backgroundColor: AppColors.primary,
        onPressed: () => showModalBottomSheet(
          context: context,
          isScrollControlled: true,
          builder: (_) => const AddTestimonyModal(),
        ),
        child: const Icon(Icons.add),
      ),
    );
  }

  Widget _buildHeader() {
    return Column(
      crossAxisAlignment: CrossAxisAlignment.start,
      children: [
        Text('Testimonios',
            style: GoogleFonts.poppins(
                fontSize: 22, fontWeight: FontWeight.bold, color: AppColors.primary)),
        const SizedBox(height: 4),
        Text('Comparte y aprende de otras experiencias.',
            style: GoogleFonts.poppins(fontSize: 13, color: Colors.black54)),
        const SizedBox(height: 10),
        TextField(
          controller: _searchController,
          onChanged: (_) => setState(() {}),
          decoration: InputDecoration(
            hintText: 'Buscar testimonios...',
            prefixIcon: const Icon(Icons.search),
            filled: true,
            fillColor: Colors.white,
            contentPadding: const EdgeInsets.symmetric(horizontal: 12),
            border: OutlineInputBorder(
              borderRadius: BorderRadius.circular(12),
              borderSide: BorderSide.none,
            ),
          ),
        ),
      ],
    );
  }
}
