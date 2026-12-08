import 'package:flutter/material.dart';
import 'package:flutter_test/flutter_test.dart';
import 'package:time_tracker_app/models/analytics_report.dart';
import 'package:time_tracker_app/models/task_session.dart';

void main() {
  group('Модель TaskSession', () {
    final start = DateTime(2026, 12, 8, 10, 0);
    final end = DateTime(2026, 12, 8, 11, 30);

    test('определяет статус завершения сессии и copyWith', () {
      final active = TaskSession(
        taskName: 'Разработка модуля',
        category: 'Учёба',
        startTime: start,
        durationSeconds: 1800,
      );
      final finished = active.copyWith(endTime: end, durationSeconds: 5400);

      expect(active.isCompleted, isFalse);
      expect(finished.isCompleted, isTrue);
      expect(finished.taskName, 'Разработка модуля');
      expect(finished.durationSeconds, 5400);
    });

    test('сериализуется в Map и восстанавливается через fromMap', () {
      final session = TaskSession(
        id: 1,
        taskName: 'Настройка CI/CD',
        category: 'Разработка',
        startTime: start,
        endTime: end,
        durationSeconds: 5400,
      );

      final restored = TaskSession.fromMap(session.toMap());

      expect(restored.id, 1);
      expect(restored.taskName, 'Настройка CI/CD');
      expect(restored.category, 'Разработка');
      expect(restored.startTime, start);
      expect(restored.endTime, end);
      expect(restored.durationSeconds, 5400);
    });
  });

  group('Модель AnalyticsReport', () {
    test('возвращает isEmpty = true при отсутствии инсайтов', () {
      const report = AnalyticsReport();
      expect(report.isEmpty, isTrue);
      expect(report.items, isEmpty);
    });

    test('выводит предупреждение о выгорании первым по приоритету', () {
      const peak = InsightItem(
        icon: Icons.bolt,
        title: 'Пик продуктивности',
        message: '10:00–12:00',
        type: InsightType.positive,
      );
      const trend = InsightItem(
        icon: Icons.trending_up,
        title: 'Тренд',
        message: '+15% за неделю',
        type: InsightType.info,
      );
      const burnout = InsightItem(
        icon: Icons.warning,
        title: 'Риск выгорания',
        message: 'Высокая нагрузка',
        type: InsightType.warning,
      );

      const report = AnalyticsReport(
        peakProductivity: peak,
        trendInsight: trend,
        burnoutWarning: burnout,
      );

      expect(report.isEmpty, isFalse);
      expect(report.items, [burnout, trend, peak]);
    });
  });
}
