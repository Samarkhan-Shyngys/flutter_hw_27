# hw27

Приложение для дня 27: **BLoC / Cubit** (flutter_bloc). Содержит примеры на Cubit (счётчик с историей), Bloc (форма логина с валидацией) и практический экран загрузки данных.

## Скриншоты экранов

Скриншоты лежат в папке [`screens/`](screens/).

### Главное меню

Стартовый экран со списком разделов: Cubit-счётчик, форма логина, загрузка данных.

![Главное меню](screens/main.png)

### Cubit: Счётчик + история

Экран счётчика на Cubit: значение, история последних 10 действий (increment/decrement), кнопки +/− и очистка состояния.

![Счётчик + история](screens/increment.png)

### Bloc: Форма логина

Форма входа на Bloc: поля Email и Пароль с валидацией, состояния loading / success / error.

![Форма логина](screens/Bloc-login.png)

### Практика: Загрузка данных

Экран с тремя состояниями (начальное, загрузка, успех/ошибка) и кнопкой «Повторить».

![Загрузка данных](screens/download.png)

---

## Getting Started

This project is a starting point for a Flutter application.

A few resources to get you started if this is your first Flutter project:

- [Lab: Write your first Flutter app](https://docs.flutter.dev/get-started/codelab)
- [Cookbook: Useful Flutter samples](https://docs.flutter.dev/cookbook)

For help getting started with Flutter development, view the
[online documentation](https://docs.flutter.dev/), which offers tutorials,
samples, guidance on mobile development, and a full API reference.
