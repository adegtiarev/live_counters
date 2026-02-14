import 'package:drift/drift.dart';
import 'package:uuid/uuid.dart';
import 'package:live_counters/src/database/database.dart';

class CounterRepository {
  final AppDatabase db;
  final _uuid = const Uuid();

  CounterRepository(this.db);

  // 1. Стрим для получения всех счетчиков.
  // Drift сам будет уведомлять UI, когда данные в таблице LiveCounters изменятся.
  Stream<List<LiveCounter>> watchCounters() => db.select(db.liveCounters).watch();

  // 2. Создание нового счетчика
  Future<void> createCounter(String title, int colorValue) async {
    await db.into(db.liveCounters).insert(
      LiveCountersCompanion.insert(
        id: _uuid.v4(),
        title: title,
        colorValue: colorValue,
        value: const Value(0), // Начальное значение
      ),
    );
  }

  // 3. Главная логика: нажатие на счетчик
  Future<void> incrementCounter(String counterId) async {
    // Используем транзакцию: либо всё запишется, либо ничего
    await db.transaction(() async {
      // Записываем событие клика
      await db.into(db.counterEvents).insert(
        CounterEventsCompanion.insert(
          id: _uuid.v4(),
          counterId: counterId,
          timestamp: DateTime.now(),
        ),
      );

      // Увеличиваем значение в основной таблице
      // Сначала найдем текущий счетчик
      final currentCounter = await (db.select(db.liveCounters)
        ..where((t) => t.id.equals(counterId)))
          .getSingle();

      // Обновляем его
      await (db.update(db.liveCounters)..where((t) => t.id.equals(counterId))).write(
        LiveCountersCompanion(
          value: Value(currentCounter.value + 1),
        ),
      );
    });
  }

  Future<void> deleteCounter(String id) async {
    // Важно: благодаря внешнему ключу (references),
    // мы должны решить, что делать с событиями.
    // Пока просто удалим сам счетчик.
    await (db.delete(db.liveCounters)..where((t) => t.id.equals(id))).go();
  }

  Future<List<CounterEvent>> getEventsForCounter(String counterId) async {
    return await (db.select(db.counterEvents)
      ..where((t) => t.counterId.equals(counterId))
      ..orderBy([(t) => OrderingTerm.desc(t.timestamp)]))
        .get();
  }
}


