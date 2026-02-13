import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:live_counters/src/database/database.dart';
import 'package:live_counters/src/providers/repository_provider.dart';

part 'counters_provider.g.dart';

// Alias List<LiveCounter> to help riverpod_generator
typedef LiveCounterList = List<LiveCounter>;

@riverpod
Stream<LiveCounterList> countersStream(Ref ref) {
  final repository = ref.watch(counterRepositoryProvider);
  return repository.watchCounters();
}
