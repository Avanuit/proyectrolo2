import 'package:flutter/material.dart';
import 'package:google_fonts/google_fonts.dart';
import '../models/diary_entry.dart';
import '../widgets/mood_chart.dart';
import '../widgets/diary_entry_card.dart';
import '../utils/app_colors.dart';
import '../utils/app_routes.dart';

class DiaryScreen extends StatefulWidget {
  const DiaryScreen({Key? key}) : super(key: key);

  @override
  State<DiaryScreen> createState() => _DiaryScreenState();
}

class _DiaryScreenState extends State<DiaryScreen> {
  List<DiaryEntry> _entries = [];

  @override
  void initState() {
    super.initState();
  
    _entries = [
      DiaryEntry(
        date: DateTime.now(),
        level: 8,
        emojiKey: 'alegre',
        note: 'Me siento muy bien hoy, salí a caminar y pasé tiempo de calidad con mi familia',
        causes: ['Ejercicio', 'Familia', 'Naturaleza'],
      ),
      DiaryEntry(
        date: DateTime.now().subtract(const Duration(days: 1)),
        level: 7,
        emojiKey: 'tranquilo',
        note: 'Día tranquilo en casa, leí un buen libro y medité por la mañana',
        causes: ['Meditación', 'Lectura'],
      ),
      DiaryEntry(
        date: DateTime.now().subtract(const Duration(days: 2)),
        level: 5,
        emojiKey: 'neutral',
        note: 'Día regular, algo de estrés por el trabajo pero logré mantenerme enfocado',
        causes: ['Trabajo', 'Estrés'],
      ),
      DiaryEntry(
        date: DateTime.now().subtract(const Duration(days: 3)),
        level: 3,
        emojiKey: 'triste',
        note: 'Día difícil, me sentí abrumado pero recordé mis técnicas de respiración',
        causes: ['Ansiedad', 'Respiración'],
      ),
    ];
  }

  List<int> getWeeklyLevelsInt() {
    final Map<int, List<int>> map = {for (var i = 0; i < 7; i++) i: []};
    for (final e in _entries) {
      final weekdayIndex = (e.date.weekday == DateTime.sunday) ? 6 : e.date.weekday - 1;
      map[weekdayIndex]!.add(e.level);
    }
    return List.generate(7, (i) {
      final list = map[i]!;
      if (list.isEmpty) return 0;
      final avg = list.reduce((a, b) => a + b) / list.length;
      return avg.round();
    });
  }

  List<double> _scaleToMoodChart(List<int> intLevels) {
    return intLevels.map((v) {
      if (v <= 0) return 0.0;
      final scaled = (v / 2.2);
      return scaled.clamp(0.0, 4.5);
    }).toList();
  }

  List<String> _weekDayLabels() {
    return const ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
  }

  double getAvgWeek() {
    final levels = getWeeklyLevelsInt().where((v) => v > 0).toList();
    if (levels.isEmpty) return 0.0;
    final s = levels.reduce((a, b) => a + b);
    return s / levels.length;
  }

  Future<void> _openAddEntry() async {
    final result = await Navigator.of(context).pushNamed(AppRoutes.emotionalRegistration);
    if (result != null && result is Map) {
      final newEntry = DiaryEntry(
        date: DateTime.now(),
        level: ((result['level'] as double?) ?? (result['level'] ?? 7)).round(),
        emojiKey: result['emoji'] ?? 'neutral',
        note: result['note'] ?? '',
        causes: List<String>.from(result['causas'] ?? []),
      );
      setState(() {
        _entries.insert(0, newEntry);
      });
    }
  }

  void _openEntryDetail(DiaryEntry entry) {
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: Text(entry.displayDate),
        content: SingleChildScrollView(
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.start,
            children: [
              Text('Nivel: ${entry.level}/10'),
              const SizedBox(height: 8),
              Text('Emoción: ${entry.emojiKey}'),
              const SizedBox(height: 8),
              Text('Causas: ${entry.causes.join(', ')}'),
              const SizedBox(height: 12),
              Text('Nota:'),
              const SizedBox(height: 6),
              Text(entry.note.isNotEmpty ? entry.note : 'Sin nota'),
            ],
          ),
        ),
        actions: [
          TextButton(onPressed: () => Navigator.of(ctx).pop(), child: const Text('Cerrar')),
        ],
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    final weekLevelsInt = getWeeklyLevelsInt();
    final moodValues = _scaleToMoodChart(weekLevelsInt);
    final days = _weekDayLabels();
    final avg = getAvgWeek();

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.symmetric(horizontal: 14, vertical: 10),
          child: Column(
            children: [
              // Header
              Container(
                padding: const EdgeInsets.symmetric(horizontal: 12, vertical: 12),
                decoration: BoxDecoration(
                  gradient: const LinearGradient(
                    colors: [AppColors.primary, AppColors.secondary],
                    begin: Alignment.topLeft,
                    end: Alignment.bottomRight,
                  ),
                  borderRadius: BorderRadius.circular(12),
                ),
                child: Row(
                  children: [
                    Text('Mi Diario Emocional',
                        style: GoogleFonts.poppins(
                          color: Colors.white,
                          fontSize: 18,
                          fontWeight: FontWeight.w700,
                        )),
                    const Spacer(),
                    IconButton(
                      onPressed: () {
                        // TODO: abrir selector de rango (calendar)
                      },
                      icon: const Icon(Icons.calendar_today, color: Colors.white),
                    ),
                    IconButton(
                      onPressed: () {
                        // TODO: abrir búsqueda
                      },
                      icon: const Icon(Icons.search, color: Colors.white),
                    ),
                  ],
                ),
              ),

              const SizedBox(height: 12),

              // Chart card
              MoodChart(moodValues: moodValues, days: days),

              const SizedBox(height: 12),

              // Title: registros diarios
              Row(
                children: [
                  Text('Registros diarios',
                      style: GoogleFonts.poppins(fontWeight: FontWeight.w700, fontSize: 16)),
                  const Spacer(),
                ],
              ),

              const SizedBox(height: 8),

              // Expanded list of entries
              Expanded(
                child: ListView.builder(
                  padding: EdgeInsets.zero,
                  itemCount: _entries.length,
                  itemBuilder: (context, idx) {
                    final entry = _entries[idx];
                    return DiaryEntryCard(
                      entry: entry,
                      onTap: () => _openEntryDetail(entry),
                    );
                  },
                ),
              ),

              // Reflection card
              Card(
                shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                color: AppColors.primary.withOpacity(0.06),
                child: Padding(
                  padding: const EdgeInsets.all(12),
                  child: Row(
                    children: [
                      const Icon(Icons.lightbulb, color: Colors.purple),
                      const SizedBox(width: 10),
                      Expanded(
                        child: Text(
                          'Reflexión de la semana\nBasada en tu progreso emocional',
                          style: GoogleFonts.poppins(fontSize: 13),
                        ),
                      ),
                      TextButton(
                        onPressed: () {
                          // TODO: recomendaciones personalizadas
                        },
                        child: Text('Ver más consejos', style: TextStyle(color: AppColors.primary)),
                      )
                    ],
                  ),
                ),
              )
            ],
          ),
        ),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: _openAddEntry,
        backgroundColor: AppColors.primary,
        child: const Icon(Icons.add),
      ),

    );
  }
}
