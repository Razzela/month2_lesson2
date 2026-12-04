import 'package:flutter/material.dart';

class ModalSheetApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  void openSheet(BuildContext context) {
    showModalBottomSheet(
      context: context,
      shape: RoundedRectangleBorder(
        borderRadius: BorderRadius.vertical(top: Radius.circular(20)),
      ),
      isDismissible: true,
      builder: (context) {
        return Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            SizedBox(height: 12),
            Container(
              width: 40,
              height: 4,
              decoration: BoxDecoration(
                color: Colors.grey.shade400,
                borderRadius: BorderRadius.circular(4),
              ),
            ),
            SizedBox(height: 16),
            bottomItem(context, icon: Icons.share, text: 'Поделиться'),
            bottomItem(context, icon: Icons.link, text: 'Копировать ссылку'),
            bottomItem(context, icon: Icons.edit, text: 'Редактировать'),
            bottomItem(context, icon: Icons.delete, text: 'Удалить'),
            SizedBox(height: 16),
          ],
        );
      },
    );
  }

  Widget bottomItem(
    BuildContext context, {
    required IconData icon,
    required String text,
  }) {
    return ListTile(
      leading: Icon(icon, size: 24),
      title: Text(text, style: TextStyle(fontSize: 16)),
      onTap: () {
        final messenger = ScaffoldMessenger.of(context);
        Navigator.pop(context);
        messenger.showSnackBar(
          SnackBar(
            content: Text('$text выбрано'),
            duration: Duration(seconds: 3),
          ),
        );
      },
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Пример ModalBottomSheet')),
      floatingActionButton: FloatingActionButton(
        onPressed: () => openSheet(context),
        child: Icon(Icons.add),
      ),
      body: Center(
        child: Text('Главный экран', style: TextStyle(fontSize: 20)),
      ),
    );
  }
}