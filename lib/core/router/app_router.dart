import 'package:flutter/material.dart';
import '../../features/categories_screen_feature/presentation/categories_screen.dart';
import '../../features/leaderboard_screen_feature/presentation/leaderboard_screen.dart';
import '../../features/quiz_screen_feature/presentation/quiz_screen.dart';
import '../../features/result_screen_feature/presentation/result_screen.dart';
import '../../features/start_screen_feature/presentation/start_screen.dart';

final class Routes {
  static const start = '/';
  static const categories = '/categories';
  static const quiz = '/quiz';
  static const result = '/result';
  static const leaderboard = '/leaderboard';
}

final class QuizArgs {
  final String categoryId;
  const QuizArgs({required this.categoryId});
}

final class ResultArgs {
  final int totalScore;
  final int maxScore;

  const ResultArgs({
    required this.totalScore,
    required this.maxScore,
  });
}

final class AppRouter {
  static Route<dynamic> onGenerateRoute(RouteSettings settings) {
    switch (settings.name) {
      case Routes.start:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const StartScreen(),
        );

      case Routes.categories:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const CategoriesScreen(),
        );

      case Routes.quiz:
        final args = (settings.arguments as QuizArgs?) ??
            const QuizArgs(categoryId: 'general');
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => QuizScreen(args: args),
        );

      case Routes.result:
        final args = settings.arguments as ResultArgs;
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => ResultScreen(args: args),
        );

      case Routes.leaderboard:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const LeaderboardScreen(),
        );

      default:
        return MaterialPageRoute(
          settings: settings,
          builder: (_) => const Scaffold(
            body: Center(child: Text('Route not found')),
          ),
        );
    }
  }
}
