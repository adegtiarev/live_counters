import 'package:drift/drift.dart';
import 'package:drift/native.dart';
import 'dart:io';
import 'package:path_provider/path_provider.dart';
import 'package:path/path.dart' as p;

// Это нужно для генерации кода, файл появится после запуска build_runner
part 'database.g.dart';

class LiveCounters extends Table {
  TextColumn get id => text()(); // Будем использовать UUID
  TextColumn get title => text().withLength(min: 1, max: 50)();

  IntColumn get colorValue => integer()(); // Сюда запишем hex-код цвета
  IntColumn get value => integer().withDefault(const Constant(0))();

  @override
  Set<Column> get primaryKey => {id};
}

class CounterEvents extends Table {
  TextColumn get id => text()(); // Будем использовать UUID
  TextColumn get counterId => text().references(LiveCounters, #id, onDelete: KeyAction.cascade)();

  DateTimeColumn get timestamp => dateTime()();

  @override
  Set<Column> get primaryKey => {id};
}

// Добавляем этот класс после описания таблиц
@DriftDatabase(tables: [LiveCounters, CounterEvents])
class AppDatabase extends _$AppDatabase {
  AppDatabase() : super(_openConnection());

  @override
  int get schemaVersion => 1;
}

// Функция для открытия соединения (стандартный шаблон для Drift)
LazyDatabase _openConnection() {
  return LazyDatabase(() async {
    final dbFolder = await getApplicationDocumentsDirectory();
    final file = File(p.join(dbFolder.path, 'db.sqlite'));
    return NativeDatabase(file);
  });
}
