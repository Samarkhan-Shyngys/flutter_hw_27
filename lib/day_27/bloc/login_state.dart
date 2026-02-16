part of 'login_bloc.dart';

/// Состояния формы логина: initial, loading, success, error + поля и ошибки валидации.
class LoginState extends Equatable {
  const LoginState({
    this.email = '',
    this.password = '',
    this.emailError,
    this.passwordError,
    this.status = LoginStatus.initial,
    this.message,
  });

  final String email;
  final String password;
  final String? emailError;
  final String? passwordError;
  final LoginStatus status;
  final String? message;

  bool get isValid =>
      emailError == null &&
      passwordError == null &&
      email.isNotEmpty &&
      password.isNotEmpty;

  LoginState copyWith({
    String? email,
    String? password,
    String? emailError,
    String? passwordError,
    LoginStatus? status,
    String? message,
  }) {
    return LoginState(
      email: email ?? this.email,
      password: password ?? this.password,
      emailError: emailError ?? this.emailError,
      passwordError: passwordError ?? this.passwordError,
      status: status ?? this.status,
      message: message ?? this.message,
    );
  }

  @override
  List<Object?> get props =>
      [email, password, emailError, passwordError, status, message];
}

enum LoginStatus { initial, loading, success, error }
