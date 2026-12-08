import 'package:flutter_test/flutter_test.dart';

Duration totalTime(List<Duration> sessions) =>
    sessions.fold(Duration.zero, (sum, d) => sum + d);

String formatDuration(Duration d) {
  final h = d.inHours.toString().padLeft(2, '0');
  final m = (d.inMinutes % 60).toString().padLeft(2, '0');
  final s = (d.inSeconds % 60).toString().padLeft(2, '0');
  return '$h:$m:$s';
}

void main() {
  group('Подсчёт времени', () {
    test('сумма сессий', () {
      final sessions = [const Duration(minutes: 30), const Duration(minutes: 45)];
      expect(totalTime(sessions), const Duration(hours: 1, minutes: 15));
    });

    test('пустой список даёт ноль', () {
      expect(totalTime([]), Duration.zero);
    });
  });

  group('Форматирование', () {
    test('часы, минуты, секунды', () {
      expect(formatDuration(const Duration(hours: 1, minutes: 2, seconds: 3)), '01:02:03');
    });

    test('меньше минуты', () {
      expect(formatDuration(const Duration(seconds: 7)), '00:00:07');
    });
  });
}
