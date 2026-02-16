import 'package:flutter/material.dart';
import 'package:flutter_bloc/flutter_bloc.dart';

import '../bloc/login_bloc.dart';

/// Экран логина на Bloc: валидация email/пароль, состояния loading/success/error.
/// UI разбит на мелкие виджеты, BlocBuilder/BlocSelector точечно.
class LoginScreen extends StatelessWidget {
  const LoginScreen({super.key});

  @override
  Widget build(BuildContext context) {
    return BlocProvider(
      create: (_) => LoginBloc(),
      child: const _LoginView(),
    );
  }
}

class _LoginView extends StatelessWidget {
  const _LoginView();

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: const Text('Bloc: Форма логина')),
      body: SafeArea(
        child: Padding(
          padding: const EdgeInsets.all(24),
          child: Column(
            crossAxisAlignment: CrossAxisAlignment.stretch,
            children: [
              const _EmailField(),
              const SizedBox(height: 16),
              const _PasswordField(),
              const SizedBox(height: 24),
              const _SubmitButton(),
              const SizedBox(height: 16),
              const _StatusMessage(),
            ],
          ),
        ),
      ),
    );
  }
}

class _EmailField extends StatelessWidget {
  const _EmailField();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (prev, curr) =>
          prev.email != curr.email || prev.emailError != curr.emailError,
      builder: (context, state) {
        return TextField(
          keyboardType: TextInputType.emailAddress,
          autocorrect: false,
          decoration: InputDecoration(
            labelText: 'Email',
            errorText: state.emailError,
            border: const OutlineInputBorder(),
          ),
          onChanged: (value) =>
              context.read<LoginBloc>().add(LoginEmailChanged(value)),
        );
      },
    );
  }
}

class _PasswordField extends StatelessWidget {
  const _PasswordField();

  @override
  Widget build(BuildContext context) {
    return BlocBuilder<LoginBloc, LoginState>(
      buildWhen: (prev, curr) =>
          prev.password != curr.password ||
          prev.passwordError != curr.passwordError,
      builder: (context, state) {
        return TextField(
          obscureText: true,
          decoration: InputDecoration(
            labelText: 'Пароль',
            errorText: state.passwordError,
            border: const OutlineInputBorder(),
          ),
          onChanged: (value) =>
              context.read<LoginBloc>().add(LoginPasswordChanged(value)),
        );
      },
    );
  }
}

/// Кнопка «Войти»: неактивна при loading.
class _SubmitButton extends StatelessWidget {
  const _SubmitButton();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LoginBloc, LoginState, LoginStatus>(
      selector: (state) => state.status,
      builder: (context, status) {
        final isLoading = status == LoginStatus.loading;
        return FilledButton(
          onPressed: isLoading
              ? null
              : () => context.read<LoginBloc>().add(const LoginSubmitted()),
          child: isLoading
              ? const SizedBox(
                  height: 20,
                  width: 20,
                  child: CircularProgressIndicator(strokeWidth: 2),
                )
              : const Text('Войти'),
        );
      },
    );
  }
}

/// Сообщение об успехе или ошибке (точечно по status/message).
class _StatusMessage extends StatelessWidget {
  const _StatusMessage();

  @override
  Widget build(BuildContext context) {
    return BlocSelector<LoginBloc, LoginState,
        ({LoginStatus status, String? message})>(
      selector: (state) => (status: state.status, message: state.message),
      builder: (context, data) {
        if (data.message == null || data.message!.isEmpty) {
          return const SizedBox.shrink();
        }
        final isError = data.status == LoginStatus.error;
        return Container(
          padding: const EdgeInsets.all(12),
          decoration: BoxDecoration(
            color: isError
                ? Theme.of(context).colorScheme.errorContainer
                : Theme.of(context).colorScheme.primaryContainer,
            borderRadius: BorderRadius.circular(8),
          ),
          child: Text(
            data.message!,
            style: TextStyle(
              color: isError
                  ? Theme.of(context).colorScheme.onErrorContainer
                  : Theme.of(context).colorScheme.onPrimaryContainer,
            ),
          ),
        );
      },
    );
  }
}
