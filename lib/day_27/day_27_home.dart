import 'package:flutter/material.dart';

import 'screens/counter_screen.dart';
import 'screens/login_screen.dart';
import 'practical/data_loading_screen.dart';

/// Главная страница дня 27: навигация к Cubit, Bloc и практическому экрану.
class Day27Home extends StatelessWidget {
  const Day27Home({super.key});

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Day 27: BLoC / Cubit')),
      body: ListView(
        padding: const EdgeInsets.all(16),
        children: [
          _NavTile(
            title: 'Cubit: Счётчик + история',
            subtitle: 'История последних 10 действий, очистка состояния',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const CounterScreen(),
              ),
            ),
          ),
          _NavTile(
            title: 'Bloc: Форма логина',
            subtitle: 'Валидация email/пароль, loading/success/error',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const LoginScreen(),
              ),
            ),
          ),
          _NavTile(
            title: 'Практика: Загрузка данных',
            subtitle: '3 состояния, кнопка «Повторить»',
            onTap: () => Navigator.push(
              context,
              MaterialPageRoute(
                builder: (_) => const DataLoadingScreen(),
              ),
            ),
          ),
        ],
      ),
    );
  }
}

class _NavTile extends StatelessWidget {
  const _NavTile({
    required this.title,
    required this.subtitle,
    required this.onTap,
  });

  final String title;
  final String subtitle;
  final VoidCallback onTap;

  @override
  Widget build(BuildContext context) {
    return Card(
      margin: const EdgeInsets.only(bottom: 12),
      child: ListTile(
        title: Text(title),
        subtitle: Text(subtitle),
        trailing: const Icon(Icons.arrow_forward_ios, size: 16),
        onTap: onTap,
      ),
    );
  }
}
