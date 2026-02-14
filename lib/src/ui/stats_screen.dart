import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../l10n/app_localizations.dart';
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
    final l10n = AppLocalizations.of(context)!;
    return Scaffold(
      appBar: AppBar(title: Text(widget.title)),
      body: Column(
        children: [
          const SizedBox(height: 16),
          // Переключатель фильтров
          SegmentedButton<StatPeriod>(
            segments: [
              ButtonSegment(value: StatPeriod.day, label: Text(l10n.day)),
              ButtonSegment(value: StatPeriod.week, label: Text(l10n.week)),
              ButtonSegment(value: StatPeriod.month, label: Text(l10n.month)),
              ButtonSegment(value: StatPeriod.year, label: Text(l10n.year)),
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
    final l10n = AppLocalizations.of(context)!;

    final monthLabels = [
      l10n.jan, l10n.feb, l10n.mar, l10n.apr, l10n.may, l10n.jun,
      l10n.jul, l10n.aug, l10n.sep, l10n.oct, l10n.nov, l10n.dec
    ];

    final weekLabels = [
      l10n.mon, l10n.tue, l10n.wed, l10n.thu, l10n.fri, l10n.sat, l10n.sun
    ];

    return dataAsync.when(
      data: (data) => CustomPaint(
        size: Size.infinite, // Занять всё доступное место
        painter: MyBarChartPainter(
            data: data,
            color: Theme.of(context).colorScheme.primary,
            monthLabels: monthLabels,
            weekLabels: weekLabels,
        ),
      ),
      loading: () => const Center(child: CircularProgressIndicator()),
      error: (e, _) => Center(child: Text(l10n.error(e.toString()))),
    );
  }
}

// А это сам "художник"
class MyBarChartPainter extends CustomPainter {
  final List<double> data;
  final Color color;
  final List<String> monthLabels;
  final List<String> weekLabels;

  MyBarChartPainter({
    required this.data,
    required this.color,
    required this.monthLabels,
    required this.weekLabels,
  });

  @override
  void paint(Canvas canvas, Size size) {
    if (data.isEmpty) return;

    // 1. Настройки отрисовки
    final paint = Paint()
      ..color = color
      ..style = PaintingStyle.fill;

    const double bottomPadding = 20.0; // Место для подписей (Янв, Фев...)
    const double topPadding = 20.0;    // Место для цифр над столбцами
    final double chartHeight = size.height - bottomPadding - topPadding;

    final maxData = data.reduce((a, b) => a > b ? a : b);
    final double scaleY = maxData > 0 ? chartHeight / maxData : 0;
    final double barWidth = size.width / data.length;
    final double spacing = barWidth * 0.2;

    for (int i = 0; i < data.length; i++) {
      final double barHeight = data[i] * scaleY;

      // --- Рисуем столбец ---
      final rect = Rect.fromLTRB(
        i * barWidth + (spacing / 2),
        size.height - bottomPadding - barHeight,
        (i + 1) * barWidth - (spacing / 2),
        size.height - bottomPadding,
      );

      canvas.drawRRect(
        RRect.fromRectAndRadius(rect, const Radius.circular(4)),
        paint,
      );

      // --- Рисуем цифру (сверху) ---
      if (data[i] > 0) {
        _drawText(
          canvas,
          data[i].toInt().toString(),
          Offset(i * barWidth + barWidth / 2, size.height - bottomPadding - barHeight - 15),
          fontSize: 12,
          fontWeight: FontWeight.bold,
        );
      }

      // --- Рисуем подпись (снизу) ---
      String label = '';
      if (data.length == 12) {
        label = monthLabels[i];
      } else if (data.length == 7) {
        label = weekLabels[i];
      } else if (data.length == 24) {
        // Для дня рисуем только каждый 4-й час, чтобы не частить
        if (i % 4 == 0) label = '$i:00';
      } else if (data.length > 27) {
        // Для месяца рисуем числа 1, 10, 20...
        if (i == 0 || (i + 1) % 10 == 0) label = '${i + 1}';
      }

      if (label.isNotEmpty) {
        _drawText(
          canvas,
          label,
          Offset(i * barWidth + barWidth / 2, size.height - 5),
        );
      }
    }
  }

  // Вспомогательный метод для центрирования текста
  void _drawText(Canvas canvas, String text, Offset center, {double fontSize = 10, FontWeight fontWeight = FontWeight.normal}) {
    final textPainter = TextPainter(
      text: TextSpan(
        text: text,
        style: TextStyle(color: Colors.grey, fontSize: fontSize, fontWeight: fontWeight),
      ),
      textDirection: TextDirection.ltr,
    )..layout();

    // Сдвигаем текст так, чтобы точка center была ровно посередине надписи
    textPainter.paint(
      canvas,
      Offset(center.dx - textPainter.width / 2, center.dy - textPainter.height),
    );
  }


  @override
  bool shouldRepaint(covariant MyBarChartPainter oldDelegate) {
    return oldDelegate.data != data ||
           oldDelegate.color != color ||
           oldDelegate.monthLabels != monthLabels ||
           oldDelegate.weekLabels != weekLabels;
  }
}
