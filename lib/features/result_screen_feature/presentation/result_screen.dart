import 'package:flutter/material.dart';
import '../../../core/router/app_router.dart';

class ResultScreen extends StatelessWidget {
  final ResultArgs args;
  const ResultScreen({super.key, required this.args});

  String get remark {
    final ratio = args.maxScore == 0 ? 0 : args.totalScore / args.maxScore;
    if (ratio >= 0.8) return 'Отлично!';
    if (ratio >= 0.5) return 'Неплохо!';
    return 'Попробуй ещё раз.';
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Результат')),
      body: Center(
        child: Padding(
          padding: const EdgeInsets.all(16),
          child: Column(
            mainAxisAlignment: MainAxisAlignment.center,
            children: [
              Text(remark, style: Theme.of(context).textTheme.headlineSmall),
              const SizedBox(height: 8),
              Text('Счёт: ${args.totalScore} / ${args.maxScore}'),
              const SizedBox(height: 16),
              FilledButton(
                onPressed: () {
                  Navigator.pushNamedAndRemoveUntil(
                    context,
                    Routes.start,
                        (_) => false,
                  );
                },
                child: const Text('На главную'),
              ),
            ],
          ),
        ),
      ),
    );
  }
}
