
import 'package:flutter/material.dart';

void main() {
  runApp(const DialogDemoApp());
}
/// ----------------------------
/// ГЛАВНОЕ ПРИЛОЖЕНИЕ
/// ----------------------------
class DialogDemoApp extends StatelessWidget {
  const DialogDemoApp({super.key});
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Dialog Demo',
      theme: ThemeData(
        useMaterial3: true,
        colorSchemeSeed: Colors.blue,
      ),
      home: const HomePage(),
    );
  }
}
/// ----------------------------
/// ГЛАВНЫЙ ЭКРАН
/// ----------------------------
class HomePage extends StatelessWidget {
  const HomePage({super.key});
  /// МЕТОД ПОКАЗА DIALOG
  void showConfirmDialog(BuildContext context) {
    showDialog(
      context: context,
      /// builder — возвращает сам диалог
      builder: (context) {
        return AlertDialog(
          title: const Text('Подтверждение'),
          content: const Text('Вы уверены?'),
          /// КНОПКИ ВНИЗУ DIALOG
          actions: [
            /// КНОПКА ОТМЕНЫ
            TextButton(
              onPressed: () => Navigator.pop(context),
              child: const Text('Отмена'),
            ),
            /// КНОПКА ОК
            ElevatedButton(
              onPressed: () {
                Navigator.pop(context);
                /// SnackBar для демонстрации действия
                ScaffoldMessenger.of(context).showSnackBar(
                  const SnackBar(
                    content: Text('Вы нажали ОК'),
                  ),
                );
              },
              child: const Text('ОК'),
            ),
          ],
        );
      },
    );
  }
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('showDialog пример'),
      ),
      body: Center(
        child: ElevatedButton(
          onPressed: () => showConfirmDialog(context),
          child: const Text('Показать диалог'),
        ),
      ),
    );
  }
}

