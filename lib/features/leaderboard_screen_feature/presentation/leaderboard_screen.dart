import 'package:flutter/material.dart';

class LeaderboardScreen extends StatelessWidget {
  const LeaderboardScreen({super.key});

  static const _rows = <Map<String, Object>>[
    {'name': 'Alice', 'score': 120},
    {'name': 'Bob', 'score': 95},
    {'name': 'Charlie', 'score': 70},
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Таблица лидеров')),
      body: ListView.builder(
        padding: const EdgeInsets.all(16),
        itemCount: _rows.length,
        itemBuilder: (context, i) {
          final row = _rows[i];
          return Card(
            child: ListTile(
              leading: CircleAvatar(child: Text('${i + 1}')),
              title: Text(row['name'] as String),
              trailing: Text('${row['score']}'),
            ),
          );
        },
      ),
    );
  }
}
