import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../cubit/counter_cubit.dart';
import '../cubit/counter_state.dart';

/// Экран счётчика на Cubit: счётчик + история (последние 10) + очистка.
/// UI разбит на мелкие виджеты, используется BlocBuilder/BlocSelector точечно.
class CounterScreen extends StatelessWidget {
  const CounterScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CounterCubit(),
      child: const _CounterView(),
    );
  }
}

class _CounterView extends StatelessWidget {
  const _CounterView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Cubit: Счётчик + история'),
        actions: [
          IconButton(
            icon: const Icon(Icons.clear_all),
            onPressed: () => context.read<CounterCubit>().clear(),
            tooltip: 'Очистить',
          ),
        ],
      ),
      body: const Column(
        children: [
          _CounterDisplay(),
          Divider(height: 1),
          Expanded(child: _HistoryList()),
        ],
      ),
      floatingActionButton: const _FloatingActions(),
    );
  }
}

/// Только значение счётчика — перестраивается только при изменении count.
class _CounterDisplay extends StatelessWidget {
  const _CounterDisplay();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<CounterCubit, CounterState, int>(
      selector: (state) => state.count,
      builder: (context, count) {
        return Padding(
          padding: const EdgeInsets.all(24),
          child: Text(
            '$count',
            style: Theme.of(context).textTheme.displayLarge,
          ),
        );
      },
    );
  }
}

/// Список последних 10 событий.
class _HistoryList extends StatelessWidget {
  const _HistoryList();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<CounterCubit, CounterState>(
      buildWhen: (prev, curr) => prev.history != curr.history,
      builder: (context, state) {
        if (state.history.isEmpty) {
          return const Center(
            child: Text('История пуста. Нажмите + или −'),
          );
        }
        return ListView.builder(
          padding: const EdgeInsets.symmetric(horizontal: 16, vertical: 8),
          itemCount: state.history.length,
          itemBuilder: (context, i) => ListTile(
            dense: true,
            leading: Text('${i + 1}.', style: const TextStyle(fontSize: 12)),
            title: Text(
              state.history[i],
              style: const TextStyle(fontSize: 13),
            ),
          ),
        );
      },
    );
  }
}

class _FloatingActions extends StatelessWidget {
  const _FloatingActions();

  @override
  Widget build(BuildContext context) {
    return Row(
      mainAxisAlignment: MainAxisAlignment.end,
      children: [
        FloatingActionButton(
          heroTag: 'dec',
          onPressed: () => context.read<CounterCubit>().decrement(),
          child: const Icon(Icons.remove),
        ),
        const SizedBox(width: 12),
        FloatingActionButton(
          heroTag: 'inc',
          onPressed: () => context.read<CounterCubit>().increment(),
          child: const Icon(Icons.add),
        ),
      ],
    );
  }
}
