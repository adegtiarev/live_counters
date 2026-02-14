// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'database.dart';

// ignore_for_file: type=lint
class $LiveCountersTable extends LiveCounters
    with TableInfo<$LiveCountersTable, LiveCounter> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $LiveCountersTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _titleMeta = const VerificationMeta('title');
  @override
  late final GeneratedColumn<String> title = GeneratedColumn<String>(
      'title', aliasedName, false,
      additionalChecks:
          GeneratedColumn.checkTextLength(minTextLength: 1, maxTextLength: 50),
      type: DriftSqlType.string,
      requiredDuringInsert: true);
  static const VerificationMeta _colorValueMeta =
      const VerificationMeta('colorValue');
  @override
  late final GeneratedColumn<int> colorValue = GeneratedColumn<int>(
      'color_value', aliasedName, false,
      type: DriftSqlType.int, requiredDuringInsert: true);
  static const VerificationMeta _valueMeta = const VerificationMeta('value');
  @override
  late final GeneratedColumn<int> value = GeneratedColumn<int>(
      'value', aliasedName, false,
      type: DriftSqlType.int,
      requiredDuringInsert: false,
      defaultValue: const Constant(0));
  @override
  List<GeneratedColumn> get $columns => [id, title, colorValue, value];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'live_counters';
  @override
  VerificationContext validateIntegrity(Insertable<LiveCounter> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('title')) {
      context.handle(
          _titleMeta, title.isAcceptableOrUnknown(data['title']!, _titleMeta));
    } else if (isInserting) {
      context.missing(_titleMeta);
    }
    if (data.containsKey('color_value')) {
      context.handle(
          _colorValueMeta,
          colorValue.isAcceptableOrUnknown(
              data['color_value']!, _colorValueMeta));
    } else if (isInserting) {
      context.missing(_colorValueMeta);
    }
    if (data.containsKey('value')) {
      context.handle(
          _valueMeta, value.isAcceptableOrUnknown(data['value']!, _valueMeta));
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  LiveCounter map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return LiveCounter(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      title: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}title'])!,
      colorValue: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}color_value'])!,
      value: attachedDatabase.typeMapping
          .read(DriftSqlType.int, data['${effectivePrefix}value'])!,
    );
  }

  @override
  $LiveCountersTable createAlias(String alias) {
    return $LiveCountersTable(attachedDatabase, alias);
  }
}

class LiveCounter extends DataClass implements Insertable<LiveCounter> {
  final String id;
  final String title;
  final int colorValue;
  final int value;
  const LiveCounter(
      {required this.id,
      required this.title,
      required this.colorValue,
      required this.value});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['title'] = Variable<String>(title);
    map['color_value'] = Variable<int>(colorValue);
    map['value'] = Variable<int>(value);
    return map;
  }

  LiveCountersCompanion toCompanion(bool nullToAbsent) {
    return LiveCountersCompanion(
      id: Value(id),
      title: Value(title),
      colorValue: Value(colorValue),
      value: Value(value),
    );
  }

  factory LiveCounter.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return LiveCounter(
      id: serializer.fromJson<String>(json['id']),
      title: serializer.fromJson<String>(json['title']),
      colorValue: serializer.fromJson<int>(json['colorValue']),
      value: serializer.fromJson<int>(json['value']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'title': serializer.toJson<String>(title),
      'colorValue': serializer.toJson<int>(colorValue),
      'value': serializer.toJson<int>(value),
    };
  }

  LiveCounter copyWith(
          {String? id, String? title, int? colorValue, int? value}) =>
      LiveCounter(
        id: id ?? this.id,
        title: title ?? this.title,
        colorValue: colorValue ?? this.colorValue,
        value: value ?? this.value,
      );
  LiveCounter copyWithCompanion(LiveCountersCompanion data) {
    return LiveCounter(
      id: data.id.present ? data.id.value : this.id,
      title: data.title.present ? data.title.value : this.title,
      colorValue:
          data.colorValue.present ? data.colorValue.value : this.colorValue,
      value: data.value.present ? data.value.value : this.value,
    );
  }

  @override
  String toString() {
    return (StringBuffer('LiveCounter(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('colorValue: $colorValue, ')
          ..write('value: $value')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, title, colorValue, value);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is LiveCounter &&
          other.id == this.id &&
          other.title == this.title &&
          other.colorValue == this.colorValue &&
          other.value == this.value);
}

class LiveCountersCompanion extends UpdateCompanion<LiveCounter> {
  final Value<String> id;
  final Value<String> title;
  final Value<int> colorValue;
  final Value<int> value;
  final Value<int> rowid;
  const LiveCountersCompanion({
    this.id = const Value.absent(),
    this.title = const Value.absent(),
    this.colorValue = const Value.absent(),
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  LiveCountersCompanion.insert({
    required String id,
    required String title,
    required int colorValue,
    this.value = const Value.absent(),
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        title = Value(title),
        colorValue = Value(colorValue);
  static Insertable<LiveCounter> custom({
    Expression<String>? id,
    Expression<String>? title,
    Expression<int>? colorValue,
    Expression<int>? value,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (title != null) 'title': title,
      if (colorValue != null) 'color_value': colorValue,
      if (value != null) 'value': value,
      if (rowid != null) 'rowid': rowid,
    });
  }

  LiveCountersCompanion copyWith(
      {Value<String>? id,
      Value<String>? title,
      Value<int>? colorValue,
      Value<int>? value,
      Value<int>? rowid}) {
    return LiveCountersCompanion(
      id: id ?? this.id,
      title: title ?? this.title,
      colorValue: colorValue ?? this.colorValue,
      value: value ?? this.value,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (title.present) {
      map['title'] = Variable<String>(title.value);
    }
    if (colorValue.present) {
      map['color_value'] = Variable<int>(colorValue.value);
    }
    if (value.present) {
      map['value'] = Variable<int>(value.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('LiveCountersCompanion(')
          ..write('id: $id, ')
          ..write('title: $title, ')
          ..write('colorValue: $colorValue, ')
          ..write('value: $value, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

class $CounterEventsTable extends CounterEvents
    with TableInfo<$CounterEventsTable, CounterEvent> {
  @override
  final GeneratedDatabase attachedDatabase;
  final String? _alias;
  $CounterEventsTable(this.attachedDatabase, [this._alias]);
  static const VerificationMeta _idMeta = const VerificationMeta('id');
  @override
  late final GeneratedColumn<String> id = GeneratedColumn<String>(
      'id', aliasedName, false,
      type: DriftSqlType.string, requiredDuringInsert: true);
  static const VerificationMeta _counterIdMeta =
      const VerificationMeta('counterId');
  @override
  late final GeneratedColumn<String> counterId = GeneratedColumn<String>(
      'counter_id', aliasedName, false,
      type: DriftSqlType.string,
      requiredDuringInsert: true,
      defaultConstraints: GeneratedColumn.constraintIsAlways(
          'REFERENCES live_counters (id) ON DELETE CASCADE'));
  static const VerificationMeta _timestampMeta =
      const VerificationMeta('timestamp');
  @override
  late final GeneratedColumn<DateTime> timestamp = GeneratedColumn<DateTime>(
      'timestamp', aliasedName, false,
      type: DriftSqlType.dateTime, requiredDuringInsert: true);
  @override
  List<GeneratedColumn> get $columns => [id, counterId, timestamp];
  @override
  String get aliasedName => _alias ?? actualTableName;
  @override
  String get actualTableName => $name;
  static const String $name = 'counter_events';
  @override
  VerificationContext validateIntegrity(Insertable<CounterEvent> instance,
      {bool isInserting = false}) {
    final context = VerificationContext();
    final data = instance.toColumns(true);
    if (data.containsKey('id')) {
      context.handle(_idMeta, id.isAcceptableOrUnknown(data['id']!, _idMeta));
    } else if (isInserting) {
      context.missing(_idMeta);
    }
    if (data.containsKey('counter_id')) {
      context.handle(_counterIdMeta,
          counterId.isAcceptableOrUnknown(data['counter_id']!, _counterIdMeta));
    } else if (isInserting) {
      context.missing(_counterIdMeta);
    }
    if (data.containsKey('timestamp')) {
      context.handle(_timestampMeta,
          timestamp.isAcceptableOrUnknown(data['timestamp']!, _timestampMeta));
    } else if (isInserting) {
      context.missing(_timestampMeta);
    }
    return context;
  }

  @override
  Set<GeneratedColumn> get $primaryKey => {id};
  @override
  CounterEvent map(Map<String, dynamic> data, {String? tablePrefix}) {
    final effectivePrefix = tablePrefix != null ? '$tablePrefix.' : '';
    return CounterEvent(
      id: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}id'])!,
      counterId: attachedDatabase.typeMapping
          .read(DriftSqlType.string, data['${effectivePrefix}counter_id'])!,
      timestamp: attachedDatabase.typeMapping
          .read(DriftSqlType.dateTime, data['${effectivePrefix}timestamp'])!,
    );
  }

  @override
  $CounterEventsTable createAlias(String alias) {
    return $CounterEventsTable(attachedDatabase, alias);
  }
}

class CounterEvent extends DataClass implements Insertable<CounterEvent> {
  final String id;
  final String counterId;
  final DateTime timestamp;
  const CounterEvent(
      {required this.id, required this.counterId, required this.timestamp});
  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    map['id'] = Variable<String>(id);
    map['counter_id'] = Variable<String>(counterId);
    map['timestamp'] = Variable<DateTime>(timestamp);
    return map;
  }

  CounterEventsCompanion toCompanion(bool nullToAbsent) {
    return CounterEventsCompanion(
      id: Value(id),
      counterId: Value(counterId),
      timestamp: Value(timestamp),
    );
  }

  factory CounterEvent.fromJson(Map<String, dynamic> json,
      {ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return CounterEvent(
      id: serializer.fromJson<String>(json['id']),
      counterId: serializer.fromJson<String>(json['counterId']),
      timestamp: serializer.fromJson<DateTime>(json['timestamp']),
    );
  }
  @override
  Map<String, dynamic> toJson({ValueSerializer? serializer}) {
    serializer ??= driftRuntimeOptions.defaultSerializer;
    return <String, dynamic>{
      'id': serializer.toJson<String>(id),
      'counterId': serializer.toJson<String>(counterId),
      'timestamp': serializer.toJson<DateTime>(timestamp),
    };
  }

  CounterEvent copyWith({String? id, String? counterId, DateTime? timestamp}) =>
      CounterEvent(
        id: id ?? this.id,
        counterId: counterId ?? this.counterId,
        timestamp: timestamp ?? this.timestamp,
      );
  CounterEvent copyWithCompanion(CounterEventsCompanion data) {
    return CounterEvent(
      id: data.id.present ? data.id.value : this.id,
      counterId: data.counterId.present ? data.counterId.value : this.counterId,
      timestamp: data.timestamp.present ? data.timestamp.value : this.timestamp,
    );
  }

  @override
  String toString() {
    return (StringBuffer('CounterEvent(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('timestamp: $timestamp')
          ..write(')'))
        .toString();
  }

  @override
  int get hashCode => Object.hash(id, counterId, timestamp);
  @override
  bool operator ==(Object other) =>
      identical(this, other) ||
      (other is CounterEvent &&
          other.id == this.id &&
          other.counterId == this.counterId &&
          other.timestamp == this.timestamp);
}

class CounterEventsCompanion extends UpdateCompanion<CounterEvent> {
  final Value<String> id;
  final Value<String> counterId;
  final Value<DateTime> timestamp;
  final Value<int> rowid;
  const CounterEventsCompanion({
    this.id = const Value.absent(),
    this.counterId = const Value.absent(),
    this.timestamp = const Value.absent(),
    this.rowid = const Value.absent(),
  });
  CounterEventsCompanion.insert({
    required String id,
    required String counterId,
    required DateTime timestamp,
    this.rowid = const Value.absent(),
  })  : id = Value(id),
        counterId = Value(counterId),
        timestamp = Value(timestamp);
  static Insertable<CounterEvent> custom({
    Expression<String>? id,
    Expression<String>? counterId,
    Expression<DateTime>? timestamp,
    Expression<int>? rowid,
  }) {
    return RawValuesInsertable({
      if (id != null) 'id': id,
      if (counterId != null) 'counter_id': counterId,
      if (timestamp != null) 'timestamp': timestamp,
      if (rowid != null) 'rowid': rowid,
    });
  }

  CounterEventsCompanion copyWith(
      {Value<String>? id,
      Value<String>? counterId,
      Value<DateTime>? timestamp,
      Value<int>? rowid}) {
    return CounterEventsCompanion(
      id: id ?? this.id,
      counterId: counterId ?? this.counterId,
      timestamp: timestamp ?? this.timestamp,
      rowid: rowid ?? this.rowid,
    );
  }

  @override
  Map<String, Expression> toColumns(bool nullToAbsent) {
    final map = <String, Expression>{};
    if (id.present) {
      map['id'] = Variable<String>(id.value);
    }
    if (counterId.present) {
      map['counter_id'] = Variable<String>(counterId.value);
    }
    if (timestamp.present) {
      map['timestamp'] = Variable<DateTime>(timestamp.value);
    }
    if (rowid.present) {
      map['rowid'] = Variable<int>(rowid.value);
    }
    return map;
  }

  @override
  String toString() {
    return (StringBuffer('CounterEventsCompanion(')
          ..write('id: $id, ')
          ..write('counterId: $counterId, ')
          ..write('timestamp: $timestamp, ')
          ..write('rowid: $rowid')
          ..write(')'))
        .toString();
  }
}

abstract class _$AppDatabase extends GeneratedDatabase {
  _$AppDatabase(QueryExecutor e) : super(e);
  $AppDatabaseManager get managers => $AppDatabaseManager(this);
  late final $LiveCountersTable liveCounters = $LiveCountersTable(this);
  late final $CounterEventsTable counterEvents = $CounterEventsTable(this);
  @override
  Iterable<TableInfo<Table, Object?>> get allTables =>
      allSchemaEntities.whereType<TableInfo<Table, Object?>>();
  @override
  List<DatabaseSchemaEntity> get allSchemaEntities =>
      [liveCounters, counterEvents];
  @override
  StreamQueryUpdateRules get streamUpdateRules => const StreamQueryUpdateRules(
        [
          WritePropagation(
            on: TableUpdateQuery.onTableName('live_counters',
                limitUpdateKind: UpdateKind.delete),
            result: [
              TableUpdate('counter_events', kind: UpdateKind.delete),
            ],
          ),
        ],
      );
}

typedef $$LiveCountersTableCreateCompanionBuilder = LiveCountersCompanion
    Function({
  required String id,
  required String title,
  required int colorValue,
  Value<int> value,
  Value<int> rowid,
});
typedef $$LiveCountersTableUpdateCompanionBuilder = LiveCountersCompanion
    Function({
  Value<String> id,
  Value<String> title,
  Value<int> colorValue,
  Value<int> value,
  Value<int> rowid,
});

final class $$LiveCountersTableReferences
    extends BaseReferences<_$AppDatabase, $LiveCountersTable, LiveCounter> {
  $$LiveCountersTableReferences(super.$_db, super.$_table, super.$_typedResult);

  static MultiTypedResultKey<$CounterEventsTable, List<CounterEvent>>
      _counterEventsRefsTable(_$AppDatabase db) =>
          MultiTypedResultKey.fromTable(db.counterEvents,
              aliasName: $_aliasNameGenerator(
                  db.liveCounters.id, db.counterEvents.counterId));

  $$CounterEventsTableProcessedTableManager get counterEventsRefs {
    final manager = $$CounterEventsTableTableManager($_db, $_db.counterEvents)
        .filter((f) => f.counterId.id.sqlEquals($_itemColumn<String>('id')!));

    final cache = $_typedResult.readTableOrNull(_counterEventsRefsTable($_db));
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: cache));
  }
}

class $$LiveCountersTableFilterComposer
    extends Composer<_$AppDatabase, $LiveCountersTable> {
  $$LiveCountersTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnFilters(column));

  ColumnFilters<int> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnFilters(column));

  Expression<bool> counterEventsRefs(
      Expression<bool> Function($$CounterEventsTableFilterComposer f) f) {
    final $$CounterEventsTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.counterEvents,
        getReferencedColumn: (t) => t.counterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CounterEventsTableFilterComposer(
              $db: $db,
              $table: $db.counterEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LiveCountersTableOrderingComposer
    extends Composer<_$AppDatabase, $LiveCountersTable> {
  $$LiveCountersTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<String> get title => $composableBuilder(
      column: $table.title, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<int> get value => $composableBuilder(
      column: $table.value, builder: (column) => ColumnOrderings(column));
}

class $$LiveCountersTableAnnotationComposer
    extends Composer<_$AppDatabase, $LiveCountersTable> {
  $$LiveCountersTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<String> get title =>
      $composableBuilder(column: $table.title, builder: (column) => column);

  GeneratedColumn<int> get colorValue => $composableBuilder(
      column: $table.colorValue, builder: (column) => column);

  GeneratedColumn<int> get value =>
      $composableBuilder(column: $table.value, builder: (column) => column);

  Expression<T> counterEventsRefs<T extends Object>(
      Expression<T> Function($$CounterEventsTableAnnotationComposer a) f) {
    final $$CounterEventsTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.id,
        referencedTable: $db.counterEvents,
        getReferencedColumn: (t) => t.counterId,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$CounterEventsTableAnnotationComposer(
              $db: $db,
              $table: $db.counterEvents,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return f(composer);
  }
}

class $$LiveCountersTableTableManager extends RootTableManager<
    _$AppDatabase,
    $LiveCountersTable,
    LiveCounter,
    $$LiveCountersTableFilterComposer,
    $$LiveCountersTableOrderingComposer,
    $$LiveCountersTableAnnotationComposer,
    $$LiveCountersTableCreateCompanionBuilder,
    $$LiveCountersTableUpdateCompanionBuilder,
    (LiveCounter, $$LiveCountersTableReferences),
    LiveCounter,
    PrefetchHooks Function({bool counterEventsRefs})> {
  $$LiveCountersTableTableManager(_$AppDatabase db, $LiveCountersTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$LiveCountersTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$LiveCountersTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$LiveCountersTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> title = const Value.absent(),
            Value<int> colorValue = const Value.absent(),
            Value<int> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LiveCountersCompanion(
            id: id,
            title: title,
            colorValue: colorValue,
            value: value,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String title,
            required int colorValue,
            Value<int> value = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              LiveCountersCompanion.insert(
            id: id,
            title: title,
            colorValue: colorValue,
            value: value,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$LiveCountersTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({counterEventsRefs = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [
                if (counterEventsRefs) db.counterEvents
              ],
              addJoins: null,
              getPrefetchedDataCallback: (items) async {
                return [
                  if (counterEventsRefs)
                    await $_getPrefetchedData<LiveCounter, $LiveCountersTable,
                            CounterEvent>(
                        currentTable: table,
                        referencedTable: $$LiveCountersTableReferences
                            ._counterEventsRefsTable(db),
                        managerFromTypedResult: (p0) =>
                            $$LiveCountersTableReferences(db, table, p0)
                                .counterEventsRefs,
                        referencedItemsForCurrentItem:
                            (item, referencedItems) => referencedItems
                                .where((e) => e.counterId == item.id),
                        typedResults: items)
                ];
              },
            );
          },
        ));
}

typedef $$LiveCountersTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $LiveCountersTable,
    LiveCounter,
    $$LiveCountersTableFilterComposer,
    $$LiveCountersTableOrderingComposer,
    $$LiveCountersTableAnnotationComposer,
    $$LiveCountersTableCreateCompanionBuilder,
    $$LiveCountersTableUpdateCompanionBuilder,
    (LiveCounter, $$LiveCountersTableReferences),
    LiveCounter,
    PrefetchHooks Function({bool counterEventsRefs})>;
typedef $$CounterEventsTableCreateCompanionBuilder = CounterEventsCompanion
    Function({
  required String id,
  required String counterId,
  required DateTime timestamp,
  Value<int> rowid,
});
typedef $$CounterEventsTableUpdateCompanionBuilder = CounterEventsCompanion
    Function({
  Value<String> id,
  Value<String> counterId,
  Value<DateTime> timestamp,
  Value<int> rowid,
});

final class $$CounterEventsTableReferences
    extends BaseReferences<_$AppDatabase, $CounterEventsTable, CounterEvent> {
  $$CounterEventsTableReferences(
      super.$_db, super.$_table, super.$_typedResult);

  static $LiveCountersTable _counterIdTable(_$AppDatabase db) =>
      db.liveCounters.createAlias(
          $_aliasNameGenerator(db.counterEvents.counterId, db.liveCounters.id));

  $$LiveCountersTableProcessedTableManager get counterId {
    final $_column = $_itemColumn<String>('counter_id')!;

    final manager = $$LiveCountersTableTableManager($_db, $_db.liveCounters)
        .filter((f) => f.id.sqlEquals($_column));
    final item = $_typedResult.readTableOrNull(_counterIdTable($_db));
    if (item == null) return manager;
    return ProcessedTableManager(
        manager.$state.copyWith(prefetchedData: [item]));
  }
}

class $$CounterEventsTableFilterComposer
    extends Composer<_$AppDatabase, $CounterEventsTable> {
  $$CounterEventsTableFilterComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnFilters<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnFilters(column));

  ColumnFilters<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnFilters(column));

  $$LiveCountersTableFilterComposer get counterId {
    final $$LiveCountersTableFilterComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.counterId,
        referencedTable: $db.liveCounters,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LiveCountersTableFilterComposer(
              $db: $db,
              $table: $db.liveCounters,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CounterEventsTableOrderingComposer
    extends Composer<_$AppDatabase, $CounterEventsTable> {
  $$CounterEventsTableOrderingComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  ColumnOrderings<String> get id => $composableBuilder(
      column: $table.id, builder: (column) => ColumnOrderings(column));

  ColumnOrderings<DateTime> get timestamp => $composableBuilder(
      column: $table.timestamp, builder: (column) => ColumnOrderings(column));

  $$LiveCountersTableOrderingComposer get counterId {
    final $$LiveCountersTableOrderingComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.counterId,
        referencedTable: $db.liveCounters,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LiveCountersTableOrderingComposer(
              $db: $db,
              $table: $db.liveCounters,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CounterEventsTableAnnotationComposer
    extends Composer<_$AppDatabase, $CounterEventsTable> {
  $$CounterEventsTableAnnotationComposer({
    required super.$db,
    required super.$table,
    super.joinBuilder,
    super.$addJoinBuilderToRootComposer,
    super.$removeJoinBuilderFromRootComposer,
  });
  GeneratedColumn<String> get id =>
      $composableBuilder(column: $table.id, builder: (column) => column);

  GeneratedColumn<DateTime> get timestamp =>
      $composableBuilder(column: $table.timestamp, builder: (column) => column);

  $$LiveCountersTableAnnotationComposer get counterId {
    final $$LiveCountersTableAnnotationComposer composer = $composerBuilder(
        composer: this,
        getCurrentColumn: (t) => t.counterId,
        referencedTable: $db.liveCounters,
        getReferencedColumn: (t) => t.id,
        builder: (joinBuilder,
                {$addJoinBuilderToRootComposer,
                $removeJoinBuilderFromRootComposer}) =>
            $$LiveCountersTableAnnotationComposer(
              $db: $db,
              $table: $db.liveCounters,
              $addJoinBuilderToRootComposer: $addJoinBuilderToRootComposer,
              joinBuilder: joinBuilder,
              $removeJoinBuilderFromRootComposer:
                  $removeJoinBuilderFromRootComposer,
            ));
    return composer;
  }
}

class $$CounterEventsTableTableManager extends RootTableManager<
    _$AppDatabase,
    $CounterEventsTable,
    CounterEvent,
    $$CounterEventsTableFilterComposer,
    $$CounterEventsTableOrderingComposer,
    $$CounterEventsTableAnnotationComposer,
    $$CounterEventsTableCreateCompanionBuilder,
    $$CounterEventsTableUpdateCompanionBuilder,
    (CounterEvent, $$CounterEventsTableReferences),
    CounterEvent,
    PrefetchHooks Function({bool counterId})> {
  $$CounterEventsTableTableManager(_$AppDatabase db, $CounterEventsTable table)
      : super(TableManagerState(
          db: db,
          table: table,
          createFilteringComposer: () =>
              $$CounterEventsTableFilterComposer($db: db, $table: table),
          createOrderingComposer: () =>
              $$CounterEventsTableOrderingComposer($db: db, $table: table),
          createComputedFieldComposer: () =>
              $$CounterEventsTableAnnotationComposer($db: db, $table: table),
          updateCompanionCallback: ({
            Value<String> id = const Value.absent(),
            Value<String> counterId = const Value.absent(),
            Value<DateTime> timestamp = const Value.absent(),
            Value<int> rowid = const Value.absent(),
          }) =>
              CounterEventsCompanion(
            id: id,
            counterId: counterId,
            timestamp: timestamp,
            rowid: rowid,
          ),
          createCompanionCallback: ({
            required String id,
            required String counterId,
            required DateTime timestamp,
            Value<int> rowid = const Value.absent(),
          }) =>
              CounterEventsCompanion.insert(
            id: id,
            counterId: counterId,
            timestamp: timestamp,
            rowid: rowid,
          ),
          withReferenceMapper: (p0) => p0
              .map((e) => (
                    e.readTable(table),
                    $$CounterEventsTableReferences(db, table, e)
                  ))
              .toList(),
          prefetchHooksCallback: ({counterId = false}) {
            return PrefetchHooks(
              db: db,
              explicitlyWatchedTables: [],
              addJoins: <
                  T extends TableManagerState<
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic,
                      dynamic>>(state) {
                if (counterId) {
                  state = state.withJoin(
                    currentTable: table,
                    currentColumn: table.counterId,
                    referencedTable:
                        $$CounterEventsTableReferences._counterIdTable(db),
                    referencedColumn:
                        $$CounterEventsTableReferences._counterIdTable(db).id,
                  ) as T;
                }

                return state;
              },
              getPrefetchedDataCallback: (items) async {
                return [];
              },
            );
          },
        ));
}

typedef $$CounterEventsTableProcessedTableManager = ProcessedTableManager<
    _$AppDatabase,
    $CounterEventsTable,
    CounterEvent,
    $$CounterEventsTableFilterComposer,
    $$CounterEventsTableOrderingComposer,
    $$CounterEventsTableAnnotationComposer,
    $$CounterEventsTableCreateCompanionBuilder,
    $$CounterEventsTableUpdateCompanionBuilder,
    (CounterEvent, $$CounterEventsTableReferences),
    CounterEvent,
    PrefetchHooks Function({bool counterId})>;

class $AppDatabaseManager {
  final _$AppDatabase _db;
  $AppDatabaseManager(this._db);
  $$LiveCountersTableTableManager get liveCounters =>
      $$LiveCountersTableTableManager(_db, _db.liveCounters);
  $$CounterEventsTableTableManager get counterEvents =>
      $$CounterEventsTableTableManager(_db, _db.counterEvents);
}
