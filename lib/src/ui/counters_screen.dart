import 'dart:math';
import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:live_counters/src/providers/counters_provider.dart';
import 'package:live_counters/src/providers/repository_provider.dart';
import 'package:live_counters/src/ui/widgets/counter_card.dart';
import '../../l10n/app_localizations.dart';

class CountersScreen extends ConsumerWidget {
  // Заменили StatelessWidget на ConsumerWidget
  const CountersScreen({super.key});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    // Слушаем поток данных
    final countersAsync = ref.watch(countersStreamProvider);
    final l10n = AppLocalizations.of(context)!;

    // Определяем ориентацию для сетки
    final orientation = MediaQuery.of(context).orientation;
    final crossAxisCount = (orientation == Orientation.portrait) ? 2 : 4;

    return Scaffold(
      appBar: AppBar(title: Text(l10n.appTitle)),
      // Riverpod дает удобный метод .when для обработки состояний стрима
      body: countersAsync.when(
        data: (counters) => GridView.builder(
          padding: const EdgeInsets.all(8),
          gridDelegate: SliverGridDelegateWithFixedCrossAxisCount(
              crossAxisCount: crossAxisCount,
              crossAxisSpacing: 8,
              mainAxisSpacing: 8,
              childAspectRatio: 1.0),
          itemCount: counters.length,
          itemBuilder: (context, index) {
            final counter = counters[index];
            return Dismissible(
              key: Key(counter.id),
              direction: DismissDirection.endToStart,
              background: Container(
                // Скругляем углы фона удаления, чтобы они не вылезали за границы сетки
                decoration: BoxDecoration(
                  color: Colors.red,
                  borderRadius: BorderRadius.circular(12),
                ),
                alignment: Alignment.centerRight,
                padding: const EdgeInsets.only(right: 20),
                margin: const EdgeInsets.all(4),
                // Небольшой отступ, чтобы красный фон не слипался
                child: const Icon(Icons.delete, color: Colors.white),
              ),
              onDismissed: (direction) {
                ref.read(counterRepositoryProvider).deleteCounter(counter.id);
              },
              // Оборачиваем карточку в SizedBox.expand, чтобы Dismissible
              // корректно считал размеры ячейки сетки
              child: SizedBox.expand(
                child: CounterCard(counter: counter),
              ),
            );
          },
        ),
        loading: () => const Center(child: CircularProgressIndicator()),
        error: (err, stack) => Center(child: Text(l10n.error(err.toString()))),
      ),
      floatingActionButton: FloatingActionButton(
        onPressed: () => _showAddCounterDialog(context, ref),
        child: const Icon(Icons.add),
      ),
    );
  }

  void _showAddCounterDialog(BuildContext context, WidgetRef ref) {
    final controller = TextEditingController();
    final l10n = AppLocalizations.of(context)!;

    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: Text(l10n.newCounter),
        content: TextField(
          controller: controller,
          autofocus: true,
          decoration: InputDecoration(hintText: l10n.counterNameHint),
        ),
        actions: [
          TextButton(
            onPressed: () => Navigator.pop(context),
            child: Text(l10n.cancel),
          ),
          ElevatedButton(
            onPressed: () {
              if (controller.text.isNotEmpty) {
                // Генерируем рандомный цвет
                final randomColor =
                    Color((Random().nextDouble() * 0xFFFFFF).toInt()).withOpacity(1.0);

                // Сохраняем в БД через репозиторий
                ref.read(counterRepositoryProvider).createCounter(
                      controller.text,
                      randomColor.value,
                    );

                Navigator.pop(context);
              }
            },
            child: Text(l10n.create),
          ),
        ],
      ),
    );
  }
}
