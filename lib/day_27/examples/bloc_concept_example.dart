import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

// --- BLoC: события → состояния, предсказуемость ---
// Мини-пример: один событие (Tap), одно состояние (счёт нажатий).

sealed class ConceptEvent extends Equatable {
  const ConceptEvent();
  @override
  List<Object?> get props => [];
}

class ConceptTapEvent extends ConceptEvent {
  const ConceptTapEvent();
}

class ConceptBloc extends Bloc<ConceptEvent, int> {
  ConceptBloc() : super(0) {
    on<ConceptTapEvent>((event, emit) => emit(state + 1));
  }
}

/// Виджет-пример: при нажатии отправляется событие, состояние (число) обновляется.
class BlocConceptExampleWidget extends StatelessWidget {
  const BlocConceptExampleWidget({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => ConceptBloc(),
      child: Builder(
        builder: (context) {
          return Column(
            mainAxisSize: MainAxisSize.min,
            children: [
              BlocBuilder<ConceptBloc, int>(
                builder: (context, count) => Text('Нажатий: $count'),
              ),
              TextButton(
                onPressed: () =>
                    context.read<ConceptBloc>().add(const ConceptTapEvent()),
                child: const Text('Нажать'),
              ),
            ],
          );
        },
      ),
    );
  }
}
