import 'package:flutter/material.dart';
import '../models/diary_entry.dart';
import '../utils/app_colors.dart';

class DiaryEntryCard extends StatelessWidget {
  final DiaryEntry entry;
  final VoidCallback? onTap;

  const DiaryEntryCard({
    Key? key,
    required this.entry,
    this.onTap,
  }) : super(key: key);

  // map emojiKey to emoji char
  String getEmoji(String key) {
    const map = {
      'alegre': '😄',
      'tranquilo': '🙂',
      'neutral': '😐',
      'triste': '😢',
      'ansioso': '😰',
      'cansado': '😴',
      'frustrado': '😠',
    };
    return map[key] ?? '🙂';
  }

  Color levelColor(int level) {
    if (level >= 8) return Colors.green;
    if (level >= 6) return Colors.lightGreen;
    if (level >= 4) return Colors.orange;
    return Colors.redAccent;
  }

  @override
  Widget build(BuildContext context) {
    final emoji = getEmoji(entry.emojiKey);
    return GestureDetector(
      onTap: onTap,
      child: Card(
        shape: RoundedRectangleBorder(borderRadius: BorderRadius.circular(12)),
        elevation: 2,
        margin: const EdgeInsets.symmetric(vertical: 8),
        child: Padding(
          padding: const EdgeInsets.symmetric(vertical: 12, horizontal: 12),
          child: Row(
            children: [
              // Emoji + date
              Column(
                crossAxisAlignment: CrossAxisAlignment.start,
                children: [
                  Text(
                    entry.date.weekday == DateTime.sunday ? 'Día' : entry.weekdayShort,
                    style: const TextStyle(fontWeight: FontWeight.w700, fontSize: 12),
                  ),
                  const SizedBox(height: 6),
                  Text(emoji, style: const TextStyle(fontSize: 28)),
                  const SizedBox(height: 6),
                  Text(entry.displayDate, style: const TextStyle(fontSize: 12, color: Colors.black54)),
                ],
              ),
              const SizedBox(width: 12),
              // Content
              Expanded(
                child: Column(
                  crossAxisAlignment: CrossAxisAlignment.start,
                  children: [
                    // Note preview
                    Text(
                      entry.note.isNotEmpty ? entry.note : 'Sin nota',
                      maxLines: 2,
                      overflow: TextOverflow.ellipsis,
                      style: const TextStyle(fontSize: 14),
                    ),
                    const SizedBox(height: 10),
                    // Chips
                    Wrap(
                      spacing: 6,
                      runSpacing: 6,
                      children: entry.causes.map((c) {
                        return Container(
                          padding: const EdgeInsets.symmetric(vertical: 4, horizontal: 8),
                          decoration: BoxDecoration(
                            color: Colors.grey.shade100,
                            borderRadius: BorderRadius.circular(8),
                          ),
                          child: Text(c, style: const TextStyle(fontSize: 12, color: Colors.black87)),
                        );
                      }).toList(),
                    )
                  ],
                ),
              ),
              const SizedBox(width: 12),
              // Level indicator
              Column(
                children: [
                  Container(
                    padding: const EdgeInsets.symmetric(vertical: 6, horizontal: 10),
                    decoration: BoxDecoration(
                      color: levelColor(entry.level).withOpacity(0.12),
                      borderRadius: BorderRadius.circular(8),
                    ),
                    child: Text('${entry.level}/10', style: TextStyle(color: levelColor(entry.level), fontWeight: FontWeight.bold)),
                  ),
                  const SizedBox(height: 6),
                ],
              )
            ],
          ),
        ),
      ),
    );
  }
}
