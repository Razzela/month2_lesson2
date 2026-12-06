import 'package:flutter/material.dart';

void main() {
  runApp(MyApp());
}

class MyApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      title: 'Каталог',
      home: CatalogScreen(),
    );
  }
}

// Первый экран - каталог
class CatalogScreen extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Каталог'), centerTitle: true),
      body: ListView.builder(
        itemCount: 10,
        itemBuilder: (context, index) {
          String title = 'Item ' + (index + 1).toString();
          String description = 'Описание элемента ' + (index + 1).toString();

          return Card(
            child: ListTile(
              leading: Icon(Icons.article),
              title: Text(title),
              subtitle: Text(description),
              onTap: () {
                // переходим на второй экран
                Navigator.push(
                  context,
                  MaterialPageRoute(
                    builder: (context) =>
                        DetailScreen(title: title, description: description),
                  ),
                );
              },
            ),
          );
        },
      ),
    );
  }
}

// Второй экран - детали
class DetailScreen extends StatefulWidget {
  final String title;
  final String description;

  DetailScreen({required this.title, required this.description});

  @override
  State<DetailScreen> createState() => _DetailScreenState();
}

class _DetailScreenState extends State<DetailScreen> {
  // false - не в избранном, true - в избранном
  bool isFavorite = false;

  @override
  Widget build(BuildContext context) {
    String buttonText;
    Color buttonColor;
    IconData buttonIcon;

    if (isFavorite == true) {
      buttonText = 'Добавлено в избранное';
      buttonColor = Colors.green;
      buttonIcon = Icons.favorite;
    } else {
      buttonText = 'Добавить в избранное';
      buttonColor = Colors.blue;
      buttonIcon = Icons.favorite_border;
    }

    return Scaffold(
      appBar: AppBar(title: Text(widget.title), centerTitle: true),
      body: Padding(
        padding: EdgeInsets.all(16),
        child: Column(
          crossAxisAlignment: CrossAxisAlignment.start,
          children: [
            Text(
              widget.title,
              style: TextStyle(fontSize: 28, fontWeight: FontWeight.bold),
            ),
            SizedBox(height: 16),
            Text(widget.description, style: TextStyle(fontSize: 18)),
            SizedBox(height: 32),
            SizedBox(
              width: double.infinity,
              child: ElevatedButton.icon(
                style: ElevatedButton.styleFrom(backgroundColor: buttonColor),
                onPressed: () {
                  setState(() {
                    // меняем true на false и наоборот
                    isFavorite = !isFavorite;
                  });
                },
                icon: Icon(buttonIcon),
                label: Text(buttonText),
              ),
            ),
            TextButton(
              onPressed: () {
                Navigator.pop(context);
              },
              child: Text('Назад'),
            ),
          ],
        ),
      ),
    );
  }
}
