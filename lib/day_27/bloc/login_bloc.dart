import 'package:flutter_bloc/flutter_bloc.dart';
import 'package:equatable/equatable.dart';

part 'login_event.dart';
part 'login_state.dart';

/// Bloc формы логина: валидация email/пароль, состояния loading/success/error.
class LoginBloc extends Bloc<LoginEvent, LoginState> {
  LoginBloc() : super(const LoginState()) {
    on<LoginEmailChanged>(_onEmailChanged);
    on<LoginPasswordChanged>(_onPasswordChanged);
    on<LoginSubmitted>(_onSubmitted);
  }

  static String? _validateEmail(String value) {
    if (value.isEmpty) return 'Введите email';
    final emailRegex = RegExp(r'^[\w-\.]+@([\w-]+\.)+[\w-]{2,4}$');
    if (!emailRegex.hasMatch(value)) return 'Некорректный email';
    return null;
  }

  static String? _validatePassword(String value) {
    if (value.isEmpty) return 'Введите пароль';
    if (value.length < 6) return 'Пароль не менее 6 символов';
    return null;
  }

  void _onEmailChanged(LoginEmailChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      email: event.email,
      emailError: _validateEmail(event.email),
      status: LoginStatus.initial,
      message: null,
    ));
  }

  void _onPasswordChanged(
      LoginPasswordChanged event, Emitter<LoginState> emit) {
    emit(state.copyWith(
      password: event.password,
      passwordError: _validatePassword(event.password),
      status: LoginStatus.initial,
      message: null,
    ));
  }

  Future<void> _onSubmitted(
      LoginSubmitted event, Emitter<LoginState> emit) async {
    final emailError = _validateEmail(state.email);
    final passwordError = _validatePassword(state.password);
    if (emailError != null || passwordError != null) {
      emit(state.copyWith(
        emailError: emailError,
        passwordError: passwordError,
        status: LoginStatus.error,
        message: 'Исправьте ошибки в форме',
      ));
      return;
    }

    emit(state.copyWith(status: LoginStatus.loading, message: null));

    // Имитация запроса на сервер.
    await Future<void>.delayed(const Duration(milliseconds: 1500));

    // Для демо: успех если пароль содержит "123", иначе ошибка.
    if (state.password.contains('123')) {
      emit(state.copyWith(
          status: LoginStatus.success, message: 'Вход выполнен'));
    } else {
      emit(state.copyWith(
        status: LoginStatus.error,
        message: 'Неверный email или пароль',
      ));
    }
  }
}
