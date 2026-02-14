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

// TODO: Аналогично напишем для дня (24 часа), недели (7 дней) и месяца (28-31 день)
}