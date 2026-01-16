import 'package:flutter/material.dart';
import 'package:quiz/features/quiz_screen_feature/presentation/widgets/answer_button.dart';
import 'package:quiz/features/quiz_screen_feature/presentation/widgets/question.dart';
import '../../../core/router/app_router.dart';

class QuizScreen extends StatefulWidget {
  final QuizArgs args;
  const QuizScreen({super.key, required this.args});

  @override
  State<QuizScreen> createState() => _QuizScreenState();
}

class _QuizScreenState extends State<QuizScreen> {
  // Вопросы по категориям (мок-данные).
  static const Map<String, List<Map<String, Object>>> _questionsByCategory = {
    'general': [
      {
        'questionText': 'Кто создал Flutter?',
        'answers': [
          {'text': 'Google', 'score': 10},
          {'text': 'Apple', 'score': 0},
          {'text': 'Microsoft', 'score': 0},
          {'text': 'Meta', 'score': 0},
        ],
      },
      {
        'questionText': 'Flutter — это…',
        'answers': [
          {'text': 'SDK для UI', 'score': 10},
          {'text': 'База данных', 'score': 0},
          {'text': 'ОС', 'score': 0},
          {'text': 'Язык программирования', 'score': 0},
        ],
      },
    ],
    'flutter': [
      {
        'questionText': 'Какой язык используется во Flutter?',
        'answers': [
          {'text': 'Dart', 'score': 10},
          {'text': 'Java', 'score': 0},
          {'text': 'Kotlin', 'score': 0},
          {'text': 'Swift', 'score': 0},
        ],
      },
      {
        'questionText': 'Какой виджет обычно используют для раскладки по вертикали?',
        'answers': [
          {'text': 'Column', 'score': 10},
          {'text': 'Row', 'score': 0},
          {'text': 'Stack', 'score': 0},
          {'text': 'Align', 'score': 0},
        ],
      },
    ],
    'math': [
      {
        'questionText': 'Сколько будет 2 + 2?',
        'answers': [
          {'text': '4', 'score': 10},
          {'text': '3', 'score': 0},
          {'text': '5', 'score': 0},
          {'text': '22', 'score': 0},
        ],
      },
      {
        'questionText': 'Сколько градусов в прямом угле?',
        'answers': [
          {'text': '90', 'score': 10},
          {'text': '45', 'score': 0},
          {'text': '180', 'score': 0},
          {'text': '360', 'score': 0},
        ],
      },
    ],
  };

  late final List<Map<String, Object>> _questions;
  late final int _maxScore;

  int _index = 0;
  int _score = 0;

  // Если захочешь экран “обзор ответов” — это уже готовые данные.
  final List<int> _pickedScores = [];

  @override
  void initState() {
    super.initState();
    _questions = _questionsByCategory[widget.args.categoryId] ??
        _questionsByCategory['general']!;

    _maxScore = _questions.fold<int>(0, (sum, q) {
      final answers = q['answers'] as List<Map<String, Object>>;
      final maxForQuestion = answers
          .map((a) => a['score'] as int)
          .reduce((a, b) => a > b ? a : b);
      return sum + maxForQuestion;
    });
  }

  void _answer(int score) {
    setState(() {
      _score += score;
      _pickedScores.add(score);
    });

    final isLast = _index >= _questions.length - 1;
    if (isLast) {
      Navigator.pushReplacementNamed(
        context,
        Routes.result,
        arguments: ResultArgs(totalScore: _score, maxScore: _maxScore),
      );
      return;
    }

    setState(() => _index++);
  }

  String _categoryTitle(String id) {
    switch (id) {
      case 'flutter':
        return 'Категория: Flutter';
      case 'math':
        return 'Категория: Математика';
      default:
        return 'Категория: Общие';
    }
  }

  @override
  Widget build(BuildContext context) {
    final q = _questions[_index];
    final answers = q['answers'] as List<Map<String, Object>>;

    final progress = (_index + 1) / _questions.length;

    return Scaffold(
      appBar: AppBar(
        title: Text(_categoryTitle(widget.args.categoryId)),
        actions: [
          IconButton(
            tooltip: 'Выйти',
            onPressed: () {
              Navigator.pushNamedAndRemoveUntil(
                context,
                Routes.start,
                    (_) => false,
              );
            },
            icon: const Icon(Icons.close),
          ),
        ],
      ),
      body: Padding(
        padding: const EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.stretch,
          children: [
            Text('Вопрос ${_index + 1} / ${_questions.length}'),
            const SizedBox(height: 8),
            LinearProgressIndicator(value: progress),
            const SizedBox(height: 16),
            Question(text: q['questionText'] as String),
            const SizedBox(height: 12),
            ...answers.map(
                  (a) => AnswerButton(
                text: a['text'] as String,
                onPressed: () => _answer(a['score'] as int),
              ),
            ),
            const Spacer(),
            Text('Очки: $_score / $_maxScore', textAlign: TextAlign.center),
          ],
        ),
      ),
    );
  }
}
