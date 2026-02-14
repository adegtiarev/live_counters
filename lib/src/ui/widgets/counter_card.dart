import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import '../../database/database.dart';
import '../../providers/repository_provider.dart';
import '../stats_screen.dart';

class CounterCard extends ConsumerWidget {
  final LiveCounter counter;

  const CounterCard({super.key, required this.counter});

  @override
  Widget build(BuildContext context, WidgetRef ref) {
    final cardColor = Color(counter.colorValue);

    // Определяем, какой текст лучше ложится на этот цвет (белый или черный)
    final brightness = ThemeData.estimateBrightnessForColor(cardColor);
    final textColor = brightness == Brightness.light ? Colors.black : Colors.white;

    return Card(
      margin: EdgeInsets.zero,
      color: cardColor,
      clipBehavior: Clip.antiAlias,
      child: InkWell(
        // Долгое нажатие увеличивает счетчик
        onLongPress: () {
          ref.read(counterRepositoryProvider).incrementCounter(counter.id);
          // Добавим легкую вибрацию для отклика (Haptic Feedback)
          Feedback.forLongPress(context);
        },
        onTap: () {
          Navigator.push(
            context,
            MaterialPageRoute(
              builder: (context) => StatsScreen(counterId: counter.id, title: counter.title),
            ),
          );
        },
        child: Padding(
          padding: const EdgeInsets.all(16.0),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(
                counter.title,
                textAlign: TextAlign.center,
                style: TextStyle(
                  color: textColor,
                  fontSize: 18,
                  fontWeight: FontWeight.bold,
                ),
              ),
              const SizedBox(height: 8),
              Text(
                '${counter.value}',
                style: TextStyle(
                  color: textColor,
                  fontSize: 32,
                  fontWeight: FontWeight.w900,
                ),
              ),
            ],
          ),
        ),
      ),
    );
  }
}