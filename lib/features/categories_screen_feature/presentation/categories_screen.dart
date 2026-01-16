import 'package:flutter/material.dart';
import '../../../core/router/app_router.dart';

class CategoriesScreen extends StatelessWidget {
  const CategoriesScreen({super.key});

  static const _categories = <Map<String, String>>[
    {'id': 'general', 'title': 'Общие'},
    {'id': 'flutter', 'title': 'Flutter'},
    {'id': 'math', 'title': 'Математика'},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Категории')),
      body: ListView.separated(
        padding: const EdgeInsets.all(16),
        itemCount: _categories.length,
        separatorBuilder: (_, __) => const SizedBox(height: 10),
        itemBuilder: (context, i) {
          final c = _categories[i];
          return ListTile(
            shape: RoundedRectangleBorder(
              borderRadius: BorderRadius.circular(12),
            ),
            tileColor: Theme.of(context).colorScheme.surfaceContainerHighest,
            title: Text(c['title']!),
            trailing: const Icon(Icons.chevron_right),
            onTap: () {
              Navigator.pushReplacementNamed(
                context,
                Routes.quiz,
                arguments: QuizArgs(categoryId: c['id']!),
              );
            },
          );
        },
      ),
    );
  }
}
