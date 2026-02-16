import 'package:flutter_bloc/flutter_bloc.dart';

import 'counter_state.dart';

/// Cubit счётчика с историей последних 10 действий и очисткой состояния.
class CounterCubit extends Cubit<CounterState> {
  CounterCubit() : super(const CounterState());

  void increment() {
    final next = state.count + 1;
    final newHistory = [
      'increment: ${state.count} → $next',
      ...state.history,
    ].take(CounterState.maxHistoryLength).toList();
    emit(state.copyWith(count: next, history: newHistory));
  }

  void decrement() {
    final next = state.count - 1;
    final newHistory = [
      'decrement: ${state.count} → $next',
      ...state.history,
    ].take(CounterState.maxHistoryLength).toList();
    emit(state.copyWith(count: next, history: newHistory));
  }

  void clear() {
    emit(const CounterState());
  }
}
