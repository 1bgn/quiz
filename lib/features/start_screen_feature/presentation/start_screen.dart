import 'package:flutter/material.dart';
import 'package:quiz/core/router/app_router.dart';

class StartScreen extends StatelessWidget {
  const StartScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Quiz')),
      body: Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            FilledButton(
              onPressed: () => Navigator.pushNamed(context, Routes.categories),
              child: const Text('Выбрать категорию'),
            ),
            const SizedBox(height: 12),
            OutlinedButton(
              onPressed: () => Navigator.pushNamed(context, Routes.leaderboard),
              child: const Text('Таблица лидеров'),
            ),
          ],
        ),
      ),
    );
  }
}
