import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

/// Состояния экрана «Загрузка данных»: initial, loading, success, error.
sealed class DataLoadingState extends Equatable {
  const DataLoadingState();

  @override
  List<Object?> get props => [];
}

class DataLoadingInitial extends DataLoadingState {
  const DataLoadingInitial();
}

class DataLoadingLoading extends DataLoadingState {
  const DataLoadingLoading();
}

class DataLoadingSuccess extends DataLoadingState {
  const DataLoadingSuccess(this.items);
  final List<String> items;

  @override
  List<Object?> get props => [items];
}

class DataLoadingError extends DataLoadingState {
  const DataLoadingError(this.message);
  final String message;

  @override
  List<Object?> get props => [message];
}

class DataLoadingCubit extends Cubit<DataLoadingState> {
  DataLoadingCubit() : super(const DataLoadingInitial());

  /// Загрузка данных (имитация). Можно вызывать повторно — «Повторить».
  Future<void> load() async {
    emit(const DataLoadingLoading());
    await Future.delayed(const Duration(milliseconds: 1200));

    // Имитация: иногда пустой список, иногда ошибка, иногда данные.
    final scenario = DateTime.now().second % 5;
    if (scenario == 0) {
      emit(const DataLoadingError('Нет соединения с сервером'));
      return;
    }
    if (scenario == 1) {
      emit(const DataLoadingSuccess([]));
      return;
    }
    emit(DataLoadingSuccess([
      'Элемент 1',
      'Элемент 2',
      'Элемент 3',
      'Длинный текст для проверки отображения в списке без переноса или с многострочным отображением',
    ]));
  }
}
