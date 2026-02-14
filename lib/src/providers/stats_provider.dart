import 'package:live_counters/src/providers/stats_service.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'repository_provider.dart';
import '../ui/stats_screen.dart'; // Чтобы видеть enum StatPeriod

part 'stats_provider.g.dart';

@riverpod
Future<List<double>> chartData(Ref ref, String counterId, StatPeriod period) async {
  final repository = ref.watch(counterRepositoryProvider);
  final events = await repository.getEventsForCounter(counterId);
  final now = DateTime.now();
  final service = StatsService(); // Можно тоже сделать провайдером, но пока так

  switch (period) {
    case StatPeriod.day:
      return service.groupByDay(events, now);
    case StatPeriod.week:
      return service.groupByWeek(events, now);
    case StatPeriod.month:
      return service.groupByMonth(events, now);
    case StatPeriod.year:
    // Используем старую логику для года
      final buckets = List<double>.filled(12, 0);
      for (var e in events) {
        if (e.timestamp.year == now.year) buckets[e.timestamp.month - 1]++;
      }
      return buckets;
  }
}