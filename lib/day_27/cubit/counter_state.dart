import 'package:equatable/equatable.dart';

/// Состояние счётчика: значение + последние 10 действий.
class CounterState extends Equatable {
  const CounterState({
    this.count = 0,
    this.history = const [],
  });

  final int count;
  final List<String> history;

  static const int maxHistoryLength = 10;

  CounterState copyWith({int? count, List<String>? history}) {
    return CounterState(
      count: count ?? this.count,
      history: history ?? this.history,
    );
  }

  @override
  List<Object?> get props => [count, history];
}
