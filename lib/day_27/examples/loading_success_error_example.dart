import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// --- Паттерн состояний: loading / success / error ---

sealed class LoadState extends Equatable {
  const LoadState();
  @override
  List<Object?> get props => [];
}

class LoadInitial extends LoadState {
  const LoadInitial();
}

class LoadLoading extends LoadState {
  const LoadLoading();
}

class LoadSuccess extends LoadState {
  const LoadSuccess(this.data);
  final String data;
  @override
  List<Object?> get props => [data];
}

class LoadError extends LoadState {
  const LoadError(this.message);
  final String message;
  @override
  List<Object?> get props => [message];
}

class LoadExampleCubit extends Cubit<LoadState> {
  LoadExampleCubit() : super(const LoadInitial());

  Future<void> load() async {
    emit(const LoadLoading());
    await Future.delayed(const Duration(seconds: 1));
    if (DateTime.now().second % 3 == 0) {
      emit(const LoadError('Ошибка загрузки'));
    } else {
      emit(LoadSuccess('Данные загружены'));
    }
  }
}

class LoadingSuccessErrorExampleWidget extends StatelessWidget {
  const LoadingSuccessErrorExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoadExampleCubit(),
      child: BlocBuilder<LoadExampleCubit, LoadState>(
        builder: (context, state) {
          return switch (state) {
            LoadInitial() => ElevatedButton(
                onPressed: () => context.read<LoadExampleCubit>().load(),
                child: const Text('Загрузить'),
              ),
            LoadLoading() => const CircularProgressIndicator(),
            LoadSuccess(:final data) => Text('Успех: $data'),
            LoadError(:final message) => Column(
                mainAxisSize: MainAxisSize.min,
                children: [
                  Text(message, style: const TextStyle(color: Colors.red)),
                  ElevatedButton(
                    onPressed: () => context.read<LoadExampleCubit>().load(),
                    child: const Text('Повторить'),
                  ),
                ],
              ),
          };
        },
      ),
    );
  }
}
