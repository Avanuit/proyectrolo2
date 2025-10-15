import 'package:flutter/foundation.dart';

class DiaryEntry {
  final DateTime date;
  final int level; // 1..10
  final String emojiKey; // e.g. 'alegre', 'triste'
  final String note;
  final List<String> causes;

  DiaryEntry({
    required this.date,
    required this.level,
    required this.emojiKey,
    required this.note,
    required this.causes,
  });

  // helper display date
  String get displayDate {
    // Example: '15 de Octubre'
    final months = [
      'Enero', 'Febrero', 'Marzo', 'Abril', 'Mayo', 'Junio',
      'Julio', 'Agosto', 'Septiembre', 'Octubre', 'Noviembre', 'Diciembre'
    ];
    return '${date.day} de ${months[date.month - 1]}';
  }

  String get weekdayShort {
    const w = ['L', 'M', 'X', 'J', 'V', 'S', 'D'];
    return w[date.weekday == 7 ? 6 : date.weekday - 1]; // Dart weekday: Mon=1..Sun=7
  }
}
