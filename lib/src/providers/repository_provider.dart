import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:live_counters/src/database/counter_repository.dart';
import 'package:live_counters/src/providers/database_provider.dart';

part 'repository_provider.g.dart';

@riverpod
CounterRepository counterRepository(Ref ref) {
  var appDatabase = ref.watch(appDatabaseProvider);
  return CounterRepository(appDatabase);
}
