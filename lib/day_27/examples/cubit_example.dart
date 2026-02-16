import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

// --- Cubit: простой вход в BLoC, без событий — только методы и состояние ---

class CubitExampleCubit extends Cubit<int> {
  CubitExampleCubit() : super(0);

  void increment() => emit(state + 1);
  void decrement() => emit(state - 1);
}

/// Мини-пример: вызов методов cubit напрямую, состояние перестраивает UI.
class CubitExampleWidget extends StatelessWidget {
  const CubitExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CubitExampleCubit(),
      child: Builder(
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BlocBuilder<CubitExampleCubit, int>(
                builder: (context, state) => Text('Значение: $state'),
              ),
              Row(
                mainAxisSize: MainAxisSize.min,
                children: [
                  IconButton(
                    onPressed: () =>
                        context.read<CubitExampleCubit>().decrement(),
                    icon: const Icon(Icons.remove),
                  ),
                  IconButton(
                    onPressed: () =>
                        context.read<CubitExampleCubit>().increment(),
                    icon: const Icon(Icons.add),
                  ),
                ],
              ),
            ],
          );
        },
      ),
    );
  }
}
