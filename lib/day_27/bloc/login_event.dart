part of 'login_bloc.dart';

/// События формы логина.
sealed class LoginEvent extends Equatable {
  const LoginEvent();

  @override
  List<Object?> get props => [];
}

/// Изменение email (для валидации на лету).
final class LoginEmailChanged extends LoginEvent {
  const LoginEmailChanged(this.email);
  final String email;

  @override
  List<Object?> get props => [email];
}

/// Изменение пароля.
final class LoginPasswordChanged extends LoginEvent {
  const LoginPasswordChanged(this.password);
  final String password;

  @override
  List<Object?> get props => [password];
}

/// Отправка формы (логин).
final class LoginSubmitted extends LoginEvent {
  const LoginSubmitted();
}
