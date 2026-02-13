import 'package:riverpod_annotation/riverpod_annotation.dart';
import 'package:live_counters/src/database/database.dart';

part 'database_provider.g.dart';

@riverpod
AppDatabase appDatabase(Ref ref) {
  final db = AppDatabase();

  // Закрываем базу, когда провайдер уничтожается (хотя для БД это редкость)
  ref.onDispose(() => db.close());

  return db;
}
