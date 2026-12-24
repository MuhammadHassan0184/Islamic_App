import 'dart:math';

enum DailyContentKind {
  dua('Dua'),
  hadith('Hadith');

  const DailyContentKind(this.label);

  final String label;
}

class DailyContentItem {
  const DailyContentItem({
    required this.id,
    required this.kind,
    required this.title,
    required this.arabic,
    required this.urdu,
    required this.reference,
  });

  final String id;
  final DailyContentKind kind;
  final String title;
  final String arabic;
  final String urdu;
  final String reference;
}

class DailyContentNotification {
  const DailyContentNotification({
    required this.dayOffset,
    required this.scheduledAt,
    required this.title,
    required this.body,
    required this.payload,
  });

  final int dayOffset;
  final DateTime scheduledAt;
  final String title;
  final String body;
  final String payload;
}

class DailyContentScheduleBuilder {
  DailyContentScheduleBuilder._();

  static const int daysToSchedule = 14;
  static const int startMinuteOfDay = 9 * 60;
  static const int endMinuteOfDay = 20 * 60;

  static List<DailyContentNotification> build({
    required DateTime now,
    required int seed,
    required List<DailyContentItem> content,
  }) {
    if (content.isEmpty) return const [];

    final today = DateTime(now.year, now.month, now.day);
    final epoch = DateTime(2000, 1, 1);
    final schedules = <DailyContentNotification>[];
    final usedContentIds = <String>{};
    var contentCycle = -1;

    for (var dayOffset = 0; dayOffset < daysToSchedule; dayOffset++) {
      final date = today.add(Duration(days: dayOffset));
      final dayNumber = date.difference(epoch).inDays;
      final cycle = dayOffset ~/ content.length;
      if (cycle != contentCycle) {
        contentCycle = cycle;
        usedContentIds.clear();
      }

      final deck = List<DailyContentItem>.of(content)
        ..shuffle(Random((seed ^ dayNumber) & 0x7fffffff));
      var availableContent = deck
          .where((item) => !usedContentIds.contains(item.id))
          .toList();
      if (availableContent.isEmpty) {
        usedContentIds.clear();
        availableContent = deck;
      }
      final item = availableContent.first;
      usedContentIds.add(item.id);

      final random = Random((seed + dayNumber * 0x45d9f3b) & 0x7fffffff);
      final minuteOfDay =
          startMinuteOfDay +
          random.nextInt(endMinuteOfDay - startMinuteOfDay + 1);
      final scheduledAt = DateTime(
        date.year,
        date.month,
        date.day,
        minuteOfDay ~/ 60,
        minuteOfDay % 60,
      );

      if (dayOffset == 0 &&
          !scheduledAt.isAfter(now.add(const Duration(seconds: 2)))) {
        continue;
      }

      schedules.add(
        DailyContentNotification(
          dayOffset: dayOffset,
          scheduledAt: scheduledAt,
          title: 'Daily ${item.kind.label}',
          body: [
            item.title,
            item.arabic,
            item.urdu,
            'Reference: ${item.reference}',
          ].join('\n'),
          payload: 'daily_content:${item.kind.name}:${item.id}',
        ),
      );
    }

    return schedules;
  }
}
