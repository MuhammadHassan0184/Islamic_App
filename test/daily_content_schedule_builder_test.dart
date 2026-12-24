import 'package:flutter_test/flutter_test.dart';
import 'package:islam786/Services/daily_content_schedule_builder.dart';

void main() {
  final content = List.generate(
    20,
    (index) => DailyContentItem(
      id: 'content-$index',
      kind: index.isEven ? DailyContentKind.dua : DailyContentKind.hadith,
      title: 'Title $index',
      arabic: 'Arabic $index',
      urdu: 'Urdu $index',
      reference: 'Reference $index',
    ),
  );

  test(
    'builds one unique content reminder per day in the chosen time window',
    () {
      final now = DateTime(2025, 1, 1, 8);
      final first = DailyContentScheduleBuilder.build(
        now: now,
        seed: 138,
        content: content,
      );
      final second = DailyContentScheduleBuilder.build(
        now: now,
        seed: 138,
        content: content,
      );

      expect(first, hasLength(DailyContentScheduleBuilder.daysToSchedule));
      expect(
        first.map((reminder) => reminder.dayOffset).toList(),
        List.generate(DailyContentScheduleBuilder.daysToSchedule, (i) => i),
      );
      expect(
        first.map((reminder) => reminder.payload).toSet(),
        hasLength(DailyContentScheduleBuilder.daysToSchedule),
      );
      expect(
        first
            .map(
              (reminder) =>
                  reminder.scheduledAt.hour * 60 + reminder.scheduledAt.minute,
            )
            .toSet()
            .length,
        greaterThan(1),
      );
      expect(
        first.map((reminder) => reminder.scheduledAt).toList(),
        second.map((reminder) => reminder.scheduledAt).toList(),
      );

      for (final reminder in first) {
        final minuteOfDay =
            reminder.scheduledAt.hour * 60 + reminder.scheduledAt.minute;
        expect(
          minuteOfDay,
          inInclusiveRange(
            DailyContentScheduleBuilder.startMinuteOfDay,
            DailyContentScheduleBuilder.endMinuteOfDay,
          ),
        );
        expect(reminder.body, contains('Arabic'));
        expect(reminder.body, contains('Urdu'));
        expect(reminder.body, contains('Reference:'));
      }
    },
  );

  test(
    'skips today when its randomly selected notification time has passed',
    () {
      final morning = DateTime(2025, 1, 1, 8);
      final initial = DailyContentScheduleBuilder.build(
        now: morning,
        seed: 138,
        content: content,
      );
      final afterNotificationTime = initial.first.scheduledAt.add(
        const Duration(minutes: 1),
      );

      final refreshed = DailyContentScheduleBuilder.build(
        now: afterNotificationTime,
        seed: 138,
        content: content,
      );

      expect(refreshed.first.dayOffset, 1);
      expect(refreshed.any((reminder) => reminder.dayOffset == 0), isFalse);
    },
  );
}
