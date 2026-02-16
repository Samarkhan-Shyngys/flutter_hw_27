import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import 'cubit_example.dart';

// --- BlocProvider, BlocBuilder, BlocListener ---
// Provider даёт экземпляр cubit потомкам.
// Builder перестраивает виджет при новом состоянии.
// Listener вызывается при новом состоянии (для snackbar, навигация и т.д.) без перестроения.

class ProviderBuilderListenerExampleWidget extends StatelessWidget {
  const ProviderBuilderListenerExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => CubitExampleCubit(),
      child: BlocListener<CubitExampleCubit, int>(
        listenWhen: (prev, curr) => curr == 5,
        listener: (context, state) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Достигнуто 5!')),
          );
        },
        child: Builder(
          builder: (context) => Column(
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
          ),
        ),
      ),
    );
  }
}
