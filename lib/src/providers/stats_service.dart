import '../database/database.dart';

class StatsService {
  // Группировка по месяцам для года
  List<double> groupEventsByMonth(List<CounterEvent> events, int year) {
    // Создаем список из 12 нулей (январь - декабрь)
    final buckets = List<double>.filled(12, 0);

    for (var event in events) {
      if (event.timestamp.year == year) {
        // В Dart месяцы идут от 1 до 12, поэтому вычитаем 1 для индекса
        buckets[event.timestamp.month - 1]++;
      }
    }
    return buckets;
  }

// 1. ДЕНЬ: 24 часа (от 00:00 до 23:59)
  List<double> groupByDay(List<CounterEvent> events, DateTime day) {
    final buckets = List<double>.filled(24, 0);
    for (var e in events) {
      if (e.timestamp.year == day.year &&
          e.timestamp.month == day.month &&
          e.timestamp.day == day.day) {
        buckets[e.timestamp.hour]++;
      }
    }
    return buckets;
  }

  // 2. НЕДЕЛЯ: 7 дней (Пн-Вс)
  List<double> groupByWeek(List<CounterEvent> events, DateTime now) {
    final buckets = List<double>.filled(7, 0);
    // Находим понедельник текущей недели
    final firstDayOfWeek = now.subtract(Duration(days: now.weekday - 1));
    final lastDayOfWeek = firstDayOfWeek.add(const Duration(days: 6));

    for (var e in events) {
      if (e.timestamp.isAfter(firstDayOfWeek.subtract(const Duration(seconds: 1))) &&
          e.timestamp.isBefore(lastDayOfWeek.add(const Duration(days: 1)))) {
        // weekday в Dart: Пн=1, Вс=7
        buckets[e.timestamp.weekday - 1]++;
      }
    }
    return buckets;
  }

  // 3. МЕСЯЦ: количество дней в месяце (28-31)
  List<double> groupByMonth(List<CounterEvent> events, DateTime now) {
    final daysInMonth = DateTime(now.year, now.month + 1, 0).day;
    final buckets = List<double>.filled(daysInMonth, 0);

    for (var e in events) {
      if (e.timestamp.year == now.year && e.timestamp.month == now.month) {
        buckets[e.timestamp.day - 1]++;
      }
    }
    return buckets;
  }
}