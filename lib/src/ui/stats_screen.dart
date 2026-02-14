import 'package:flutter/material.dart';
import 'package:flutter/src/widgets/framework.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

import '../providers/stats_provider.dart';

enum StatPeriod { day, week, month, year }

class StatsScreen extends ConsumerStatefulWidget { // Сделаем Stateful, чтобы хранить выбранный период
  final String counterId;
  final String title;

  const StatsScreen({super.key, required this.counterId, required this.title});

  @override
  ConsumerState<StatsScreen> createState() => _StatsScreenState();
}

class _StatsScreenState extends ConsumerState<StatsScreen> {
  StatPeriod selectedPeriod = StatPeriod.month;

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // Переключатель фильтров
          SegmentedButton<StatPeriod>(
            segments: const [
              ButtonSegment(value: StatPeriod.day, label: Text('День')),
              ButtonSegment(value: StatPeriod.week, label: Text('Нед.')),
              ButtonSegment(value: StatPeriod.month, label: Text('Мес.')),
              ButtonSegment(value: StatPeriod.year, label: Text('Год')),
            ],
            selected: {selectedPeriod},
            onSelectionChanged: (newSelection) {
              setState(() => selectedPeriod = newSelection.first);
            },
          ),
          const SizedBox(height: 32),
          // Здесь будет наш график
          Expanded(
            child: Padding(
              padding: const EdgeInsets.all(24.0),
              child: MyChartWidget(
                counterId: widget.counterId,
                period: selectedPeriod,
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class MyChartWidget extends ConsumerWidget {
  final String counterId;
  final StatPeriod period;

  const MyChartWidget({super.key, required this.counterId, required this.period});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final dataAsync = ref.watch(chartDataProvider(counterId, period));

    return dataAsync.when(
      data: (data) => CustomPaint(
        size: Size.infinite, // Занять всё доступное место
        painter: MyBarChartPainter(data: data, color: Theme.of(context).colorScheme.primary),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text('Ошибка: $e')),
    );
  }
}

// А это сам "художник"
class MyBarChartPainter extends CustomPainter {
  final List<double> data;
  final Color color;

  MyBarChartPainter({required this.data, required this.color});

  @override
  void paint(Canvas canvas, Size size) {
    // ТУТ БУДЕТ НАША МАГИЯ ОТРИСОВКИ
  }

  @override
  bool shouldRepaint(covariant MyBarChartPainter oldDelegate) => oldDelegate.data != data;
}