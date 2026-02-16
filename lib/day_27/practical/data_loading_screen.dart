import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'data_loading_bloc.dart';

/// Практика: экран «Загрузка данных» с 3 состояниями (loading / success / error) и кнопкой «Повторить».
class DataLoadingScreen extends StatelessWidget {
  const DataLoadingScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => DataLoadingCubit(),
      child: const _DataLoadingView(),
    );
  }
}

class _DataLoadingView extends StatelessWidget {
  const _DataLoadingView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Загрузка данных')),
      body: BlocBuilder<DataLoadingCubit, DataLoadingState>(
        builder: (context, state) {
          return switch (state) {
            DataLoadingInitial() => const _InitialBody(),
            DataLoadingLoading() => const _LoadingBody(),
            DataLoadingSuccess(:final items) => _SuccessBody(items: items),
            DataLoadingError(:final message) => _ErrorBody(message: message),
          };
        },
      ),
    );
  }
}

class _InitialBody extends StatelessWidget {
  const _InitialBody();

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          const Text('Нажмите «Загрузить»'),
          const SizedBox(height: 16),
          FilledButton.icon(
            onPressed: () => context.read<DataLoadingCubit>().load(),
            icon: const Icon(Icons.download),
            label: const Text('Загрузить'),
          ),
        ],
      ),
    );
  }
}

class _LoadingBody extends StatelessWidget {
  const _LoadingBody();

  @override
  Widget build(BuildContext context) {
    return const Center(
      child: Column(
        mainAxisSize: MainAxisSize.min,
        children: [
          CircularProgressIndicator(),
          SizedBox(height: 16),
          Text('Загрузка...'),
        ],
      ),
    );
  }
}

class _SuccessBody extends StatelessWidget {
  const _SuccessBody({required this.items});

  final List<String> items;

  @override
  Widget build(BuildContext context) {
    if (items.isEmpty) {
      return Center(
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            const Text('Список пуст'),
            const SizedBox(height: 16),
            FilledButton(
              onPressed: () => context.read<DataLoadingCubit>().load(),
              child: const Text('Повторить'),
            ),
          ],
        ),
      );
    }
    return Column(
      crossAxisAlignment: CrossAxisAlignment.stretch,
      children: [
        Expanded(
          child: ListView.builder(
            padding: const EdgeInsets.all(16),
            itemCount: items.length,
            itemBuilder: (context, i) => Padding(
              padding: const EdgeInsets.symmetric(vertical: 8),
              child: Text(
                items[i],
                style: const TextStyle(fontSize: 16),
                maxLines: 5,
                overflow: TextOverflow.ellipsis,
              ),
            ),
          ),
        ),
        Padding(
          padding: const EdgeInsets.all(16),
          child: FilledButton(
            onPressed: () => context.read<DataLoadingCubit>().load(),
            child: const Text('Повторить'),
          ),
        ),
      ],
    );
  }
}

class _ErrorBody extends StatelessWidget {
  const _ErrorBody({required this.message});

  final String message;

  @override
  Widget build(BuildContext context) {
    return Center(
      child: Padding(
        padding: const EdgeInsets.all(24),
        child: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            Icon(Icons.error_outline,
                size: 48, color: Theme.of(context).colorScheme.error),
            const SizedBox(height: 16),
            Text(
              message,
              textAlign: TextAlign.center,
              style: TextStyle(color: Theme.of(context).colorScheme.error),
            ),
            const SizedBox(height: 24),
            FilledButton.icon(
              onPressed: () => context.read<DataLoadingCubit>().load(),
              icon: const Icon(Icons.refresh),
              label: const Text('Повторить'),
            ),
          ],
        ),
      ),
    );
  }
}
