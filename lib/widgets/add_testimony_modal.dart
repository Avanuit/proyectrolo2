import 'package:flutter/material.dart';
import '../utils/app_colors.dart';

class AddTestimonyModal extends StatefulWidget {
  const AddTestimonyModal({Key? key}) : super(key: key);

  @override
  State<AddTestimonyModal> createState() => _AddTestimonyModalState();
}

class _AddTestimonyModalState extends State<AddTestimonyModal> {
  final TextEditingController _authorController = TextEditingController();
  final TextEditingController _textController = TextEditingController();
  final TextEditingController _tagController = TextEditingController();
  final List<String> _tags = [];

  void _addTag() {
    final t = _tagController.text.trim();
    if (t.isNotEmpty) {
      setState(() {
        _tags.add(t);
        _tagController.clear();
      });
    }
  }

  void _submit() {
    final author = _authorController.text.trim().isEmpty ? 'Anónimo' : _authorController.text.trim();
    final text = _textController.text.trim();
    if (text.isEmpty) {
      ScaffoldMessenger.of(context).showSnackBar(const SnackBar(content: Text('Escribe tu testimonio')));
      return;
    }
    Navigator.of(context).pop({
      'author': author,
      'text': text,
      'tags': _tags,
    });
  }

  @override
  void dispose() {
    _authorController.dispose();
    _textController.dispose();
    _tagController.dispose();
    super.dispose();
  }

  @override
  Widget build(BuildContext context) {
    return DraggableScrollableSheet(
      initialChildSize: 0.72,
      maxChildSize: 0.95,
      minChildSize: 0.4,
      builder: (context, scrollController) {
        return Container(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 12),
          decoration: const BoxDecoration(
            color: Colors.white,
            borderRadius: BorderRadius.vertical(top: Radius.circular(16)),
          ),
          child: SingleChildScrollView(
            controller: scrollController,
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.stretch,
              children: [
                const Center(
                  child: SizedBox(
                    width: 48,
                    child: Divider(thickness: 3),
                  ),
                ),
                const SizedBox(height: 6),
                const Text('Compartir testimonio', style: TextStyle(fontWeight: FontWeight.bold, fontSize: 16)),
                const SizedBox(height: 10),
                TextField(
                  controller: _authorController,
                  decoration: const InputDecoration(labelText: 'Tu nombre (opcional)'),
                ),
                const SizedBox(height: 8),
                TextField(
                  controller: _textController,
                  maxLines: 6,
                  decoration: const InputDecoration(
                    labelText: 'Escribe tu testimonio',
                    alignLabelWithHint: true,
                  ),
                ),
                const SizedBox(height: 8),
                Row(
                  children: [
                    Expanded(
                      child: TextField(
                        controller: _tagController,
                        decoration: const InputDecoration(hintText: 'Agregar etiqueta (ej: 30 días)'),
                      ),
                    ),
                    IconButton(onPressed: _addTag, icon: const Icon(Icons.add)),
                  ],
                ),
                const SizedBox(height: 8),
                Wrap(
                  spacing: 8,
                  children: _tags.map((t) {
                    return Chip(
                      label: Text(t),
                      onDeleted: () {
                        setState(() {
                          _tags.remove(t);
                        });
                      },
                    );
                  }).toList(),
                ),
                const SizedBox(height: 14),
                ElevatedButton(
                  onPressed: _submit,
                  style: ElevatedButton.styleFrom(
                    backgroundColor: AppColors.primary,
                    minimumSize: const Size(double.infinity, 48),
                    shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
                  ),
                  child: const Text('Publicar testimonio'),
                ),
                const SizedBox(height: 12),
              ],
            ),
          ),
        );
      },
    );
  }
}
