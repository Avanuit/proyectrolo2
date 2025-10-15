import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class EmotionalRegistrationScreen extends StatefulWidget {
  const EmotionalRegistrationScreen({Key? key}) : super(key: key);

  @override
  State<EmotionalRegistrationScreen> createState() =>
      _EmotionalRegistrationScreenState();
}

class _EmotionalRegistrationScreenState
    extends State<EmotionalRegistrationScreen> {
  double _sliderValue = 7; 
  String _selectedEmojiKey = 'alegre';
  final Map<String, Map<String, dynamic>> _emojis = {
    'alegre': {'icon': '😄', 'label': 'Alegre'},
    'tranquilo': {'icon': '🙂', 'label': 'Tranquilo'},
    'neutral': {'icon': '😐', 'label': 'Neutral'},
    'triste': {'icon': '😢', 'label': 'Triste'},
    'ansioso': {'icon': '😰', 'label': 'Ansioso'},
    'cansado': {'icon': '😴', 'label': 'Cansado'},
    'frustrado': {'icon': '😠', 'label': 'Frustrado'},
    
  };

  // causas predefinidas
  final List<String> _causas = [
    'Trabajo',
    'Relaciones',
    'Sueño',
    'Salud',
    'Ejercicio',
    'Tiempo libre',
    'Otro'
  ];
  final Set<String> _selectedCausas = {};

  final TextEditingController _noteController = TextEditingController();

  String get _emojiForLevel {
    // Asignación simple: si slider mayor a 7 -> alegre, <4 -> triste, etc.
    final level = _sliderValue.round();
    if (level >= 8) return 'alegre';
    if (level >= 6) return 'tranquilo';
    if (level >= 4) return 'neutral';
    if (level >= 2) return 'triste';
    return 'triste';
  }

  String get _dynamicFeedback {
    final key = _selectedEmojiKey;
    final level = _sliderValue.round();
    if (key == 'triste' || level <= 3) {
      return 'Cada día es una nueva oportunidad para sanar 💙';
    } else if (key == 'alegre' || level >= 8) {
      return '¡Genial! Disfruta este momento 🌞';
    } else if (key == 'tranquilo' || (level >= 5 && level <= 7)) {
      return 'A veces la calma es suficiente, sigue firme 🌿';
    } else {
      return 'Gracias por compartir cómo te sientes 💚';
    }
  }

  void _onSave() {

    ScaffoldMessenger.of(context).showSnackBar(
      const SnackBar(content: Text('Registro guardado ✅')),
    );

    // ejemplo simple: regresar con payload
    Navigator.of(context).pop({
      'level': _sliderValue,
      'emoji': _selectedEmojiKey,
      'causas': _selectedCausas.toList(),
      'note': _noteController.text,
      'date': DateTime.now().toIso8601String(),
    });
  }

  @override
  void dispose() {
    _noteController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    final displayedEmoji = _emojis[_selectedEmojiKey]!['icon'] as String;
    final displayedEmojiLabel = _emojis[_selectedEmojiKey]!['label'] as String;

    return Scaffold(
      backgroundColor: AppColors.background,
      body: SafeArea(
        child: Column(
          children: [
            // Header 
            Container(
              width: double.infinity,
              padding: const EdgeInsets.symmetric(vertical: 18, horizontal: 16),
              decoration: const BoxDecoration(
                gradient: LinearGradient(
                  colors: [Color(0xFFB9F6CA), Color(0xFFB39DDB)],
                  begin: Alignment.topLeft,
                  end: Alignment.bottomRight,
                ),
                borderRadius:
                    BorderRadius.vertical(bottom: Radius.circular(20.0)),
              ),
              child: Row(
                children: [
                  GestureDetector(
                    onTap: () => Navigator.of(context).maybePop(),
                    child: const CircleAvatar(
                      radius: 18,
                      backgroundColor: Colors.white24,
                      child: Icon(Icons.arrow_back, color: Colors.white),
                    ),
                  ),
                  const SizedBox(width: 12),
                  Expanded(
                    child: Column(
                      crossAxisAlignment: CrossAxisAlignment.center,
                      children: const [
                        Text(
                          'Registro Emocional',
                          style: TextStyle(
                              fontSize: 20,
                              fontWeight: FontWeight.bold,
                              color: Colors.white),
                        ),
                        SizedBox(height: 6),
                        Text(
                          'Refleja cómo te sientes hoy',
                          style: TextStyle(fontSize: 13, color: Colors.white70),
                        ),
                      ],
                    ),
                  ),
                  const CircleAvatar(
                    radius: 20,
                    backgroundImage: AssetImage('assets/profile.jpg'),
                  ),
                ],
              ),
            ),

            Expanded(
              child: SingleChildScrollView(
                padding:
                    const EdgeInsets.symmetric(horizontal: 16, vertical: 14),
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.stretch,
                  children: [
                    // Card del slider + emoji principal
                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 2,
                      child: Padding(
                        padding: const EdgeInsets.all(14),
                        child: Column(
                          children: [
                            const Text(
                              'Del 1 al 10, ¿cómo te sientes hoy?',
                              style: TextStyle(
                                  fontSize: 16, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 12),
                            // Slider con extremos emoji
                            Row(
                              children: [
                                const Text('1'),
                                const SizedBox(width: 8),
                                Expanded(
                                  child: SliderTheme(
                                    data: SliderTheme.of(context).copyWith(
                                      activeTrackColor: AppColors.primary,
                                      inactiveTrackColor:
                                          AppColors.primary.withOpacity(0.2),
                                      thumbColor: AppColors.primary,
                                      overlayColor:
                                          AppColors.primary.withOpacity(0.2),
                                    ),
                                    child: Slider(
                                      min: 1,
                                      max: 10,
                                      divisions: 9,
                                      value: _sliderValue,
                                      label: _sliderValue.round().toString(),
                                      onChanged: (v) {
                                        setState(() {
                                          _sliderValue = v;
                                          // sincronizamos el emoji por nivel si el usuario no ha escogido uno manualmente
                                          final autoKey = _emojiForLevel;
                                          if (!_userSelectedEmojiManually) {
                                            _selectedEmojiKey = autoKey;
                                          }
                                        });
                                      },
                                    ),
                                  ),
                                ),
                                const SizedBox(width: 8),
                                const Text('10'),
                              ],
                            ),
                            const SizedBox(height: 8),
                            // Emoji grande con nivel
                            Column(
                              children: [
                                Text(
                                  displayedEmoji,
                                  style: const TextStyle(fontSize: 52),
                                ),
                                const SizedBox(height: 6),
                                Text(
                                  'Nivel ${_sliderValue.round()}',
                                  style: const TextStyle(
                                      fontWeight: FontWeight.w600),
                                ),
                              ],
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Selección de emojis 
                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      elevation: 1,
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              'Selecciona el emoji que mejor te representa hoy',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 12),
                            Wrap(
                              spacing: 10,
                              runSpacing: 10,
                              children: _emojis.keys.map((key) {
                                final e = _emojis[key]!;
                                final isSelected = _selectedEmojiKey == key;
                                return GestureDetector(
                                  onTap: () {
                                    setState(() {
                                      _selectedEmojiKey = key;
                                      _userSelectedEmojiManually = true;
                                      _sliderValue = _valueForEmojiKey(key).toDouble();
                                    });
                                  },
                                  child: Container(
                                    width: (MediaQuery.of(context).size.width -
                                                64) /
                                            4 -
                                        6,
                                    padding: const EdgeInsets.symmetric(
                                        vertical: 12),
                                    decoration: BoxDecoration(
                                      color: isSelected
                                          ? AppColors.primary.withOpacity(0.12)
                                          : Colors.grey.shade100,
                                      borderRadius: BorderRadius.circular(12),
                                      border: isSelected
                                          ? Border.all(
                                              color: AppColors.primary, width: 1.5)
                                          : null,
                                    ),
                                    child: Column(
                                      children: [
                                        Text(e['icon'] as String,
                                            style:
                                                const TextStyle(fontSize: 26)),
                                        const SizedBox(height: 8),
                                        Text(
                                          e['label'] as String,
                                          style: TextStyle(
                                            fontSize: 12,
                                            color: isSelected
                                                ? AppColors.primary
                                                : Colors.black87,
                                          ),
                                        ),
                                      ],
                                    ),
                                  ),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 10),
                            const Text(
                              'Selecciona una emoción para ver tu mensaje personalizado 💜',
                              style: TextStyle(fontSize: 12, color: Colors.grey),
                              textAlign: TextAlign.center,
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Causas / chips
                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '¿Qué influyó en tu estado de hoy?',
                              style: TextStyle(
                                  fontWeight: FontWeight.w600, fontSize: 15),
                            ),
                            const SizedBox(height: 10),
                            Wrap(
                              spacing: 8,
                              runSpacing: 8,
                              children: _causas.map((c) {
                                final selected = _selectedCausas.contains(c);
                                return FilterChip(
                                  selected: selected,
                                  onSelected: (sel) {
                                    setState(() {
                                      if (sel)
                                        _selectedCausas.add(c);
                                      else
                                        _selectedCausas.remove(c);
                                    });
                                  },
                                  selectedColor:
                                      AppColors.primary.withOpacity(0.12),
                                  checkmarkColor: AppColors.primary,
                                  label: Text(c),
                                );
                              }).toList(),
                            ),
                            const SizedBox(height: 6),
                            Align(
                              alignment: Alignment.centerLeft,
                              child: TextButton.icon(
                                onPressed: () {
                                  // TODO: abrir dialog para agregar causa personalizada
                                  _showAddCauseDialog();
                                },
                                icon: const Icon(Icons.add),
                                label: const Text('Agregar causa personalizada'),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Campo de texto para reflexion
                    Card(
                      shape: RoundedRectangleBorder(
                          borderRadius: BorderRadius.circular(14)),
                      child: Padding(
                        padding: const EdgeInsets.all(12),
                        child: Column(
                          crossAxisAlignment: CrossAxisAlignment.start,
                          children: [
                            const Text(
                              '¿Qué te gustaría recordar de este día?',
                              style: TextStyle(
                                  fontSize: 15, fontWeight: FontWeight.w600),
                            ),
                            const SizedBox(height: 8),
                            TextField(
                              controller: _noteController,
                              maxLines: 5,
                              maxLength: 300,
                              decoration: InputDecoration(
                                hintText: 'Hoy me sentí... porque...',
                                filled: true,
                                fillColor: Colors.grey.shade50,
                                border: OutlineInputBorder(
                                  borderRadius: BorderRadius.circular(10),
                                  borderSide: BorderSide.none,
                                ),
                              ),
                            ),
                          ],
                        ),
                      ),
                    ),

                    const SizedBox(height: 12),

                    // Feedback dinámico
                    Container(
                      padding: const EdgeInsets.all(12),
                      decoration: BoxDecoration(
                        color: AppColors.primary.withOpacity(0.08),
                        borderRadius: BorderRadius.circular(12),
                      ),
                      child: Row(
                        children: [
                          Expanded(
                            child: Text(
                              _dynamicFeedback,
                              style: const TextStyle(
                                  fontSize: 14, fontWeight: FontWeight.w500),
                            ),
                          ),
                          const SizedBox(width: 8),
                          Text(displayedEmoji, style: const TextStyle(fontSize: 28))
                        ],
                      ),
                    ),

                    const SizedBox(height: 16),

                    // Boton guardar (gradiente)
                    SizedBox(
                      height: 52,
                      child: ElevatedButton(
                        onPressed: _onSave,
                        style: ElevatedButton.styleFrom(
                          padding: EdgeInsets.zero,
                          shape: RoundedRectangleBorder(
                              borderRadius: BorderRadius.circular(12)),
                          elevation: 3,
                        ),
                        child: Ink(
                          decoration: BoxDecoration(
                            gradient: const LinearGradient(
                                colors: [AppColors.primary, AppColors.secondary]),
                            borderRadius: BorderRadius.circular(12),
                          ),
                          child: Container(
                            alignment: Alignment.center,
                            child: const Text(
                              'Guardar Registro',
                              style: TextStyle(
                                  color: Colors.white,
                                  fontSize: 16,
                                  fontWeight: FontWeight.bold),
                            ),
                          ),
                        ),
                      ),
                    ),

                    const SizedBox(height: 10),

                    Center(
                      child: TextButton(
                        onPressed: () {
                          // TODO: ir a la bitácora emocional (navegar a pantalla correspondiente)
                          Navigator.of(context).pushNamed('/diary');
                        },
                        child: const Text('Ver mi bitácora emocional'),
                      ),
                    ),

                    const SizedBox(height: 24),
                  ],
                ),
              ),
            ),
          ],
        ),
      ),
    );
  }

  bool _userSelectedEmojiManually = false;

  int _valueForEmojiKey(String key) {
    // Mapea emojis a un valor aproximado del slider (1-10)
    switch (key) {
      case 'alegre':
        return 9;
      case 'tranquilo':
        return 7;
      case 'neutral':
        return 5;
      case 'ansioso':
        return 3;
      case 'triste':
        return 2;
      case 'cansado':
        return 4;
      case 'frustrado':
        return 2;
      default:
        return 6;
    }
  }

  void _showAddCauseDialog() {
    final TextEditingController _customController = TextEditingController();
    showDialog(
      context: context,
      builder: (ctx) => AlertDialog(
        title: const Text('Agregar causa personalizada'),
        content: TextField(
          controller: _customController,
          decoration: const InputDecoration(hintText: 'Escribe la causa...'),
        ),
        actions: [
          TextButton(
            onPressed: () {
              Navigator.of(ctx).pop();
            },
            child: const Text('Cancelar'),
          ),
          ElevatedButton(
            onPressed: () {
              final value = _customController.text.trim();
              if (value.isNotEmpty) {
                setState(() {
                  _causas.add(value);
                  _selectedCausas.add(value);
                });
                Navigator.of(ctx).pop();
              }
            },
            child: const Text('Agregar'),
          ),
        ],
      ),
    );
  }
}
