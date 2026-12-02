import 'package:flutter/material.dart';

class TelegramApp extends StatefulWidget {
  @override
  State<TelegramApp> createState() => TelegramAppState();
}

class TelegramAppState extends State<TelegramApp> {
  ThemeMode themeMode = ThemeMode.light;

  void toggleTheme() {
    setState(() {
      themeMode = themeMode == ThemeMode.light
          ? ThemeMode.dark
          : ThemeMode.light;
    });
  }

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,

      themeMode: themeMode,

      // Светлая тема
      theme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.light,
        scaffoldBackgroundColor: Colors.grey.shade200,
        colorSchemeSeed: Color(0xFF2AABEE),
        drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),

      // Темная тема
      darkTheme: ThemeData(
        useMaterial3: true,
        brightness: Brightness.dark,
        colorSchemeSeed: Color(0xFF2AABEE),
      ),

      home: HomePage(onToggleTheme: toggleTheme, themeMode: themeMode),
    );
  }
}

class HomePage extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Телеграм')),
      body: Center(child: Text('Чаты', style: TextStyle(fontSize: 24))),
      drawer: DrawerApp(onToggleTheme: onToggleTheme, themeMode: themeMode),
    );
  }
}

class DrawerApp extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const DrawerApp({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  Widget build(BuildContext context) {
    final telegramBlue = Color(0xFF2AABEE);

    return Drawer(
      child: ListView(
        padding: EdgeInsets.all(8),
        children: [
          Container(
            height: 170,
            padding: EdgeInsets.all(16),
            decoration: BoxDecoration(color: telegramBlue),
            child: Column(
              crossAxisAlignment: CrossAxisAlignment.start,
              mainAxisAlignment: MainAxisAlignment.end,
              children: [
                CircleAvatar(
                  radius: 30,
                  backgroundColor: Colors.white,
                  child: Icon(Icons.person, size: 35, color: Color(0xFF2AABEE)),
                ),
                SizedBox(height: 12),
                Text(
                  'User',
                  style: TextStyle(color: Colors.white, fontSize: 18),
                ),
                Text('+996 55 55 55', style: TextStyle(color: Colors.white)),
              ],
            ),
          ),

          drawerItem(
            context,
            icon: Icons.chat,
            title: 'Чаты',
            onTap: () => Navigator.pop(context),
          ),

          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => CallPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.person_2,
            title: 'Контакты',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => ContactPage()),
              );
            },
          ),

          Divider(),

          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.push(
                context,
                MaterialPageRoute(builder: (_) => SettingsPage()),
              );
            },
          ),

          drawerItem(
            context,
            icon: Icons.help,
            title: 'Служба поддержки',
            onTap: () {},
          ),

          Divider(),

          SwitchListTile(
            secondary: Icon(Icons.dark_mode),
            title: Text('Тёмная тема'),
            value: themeMode == ThemeMode.dark,
            onChanged: (value) {
              onToggleTheme();
            },
          ),
        ],
      ),
    );
  }

  Widget drawerItem(
    BuildContext context, {
    required IconData icon,
    required String title,
    required VoidCallback onTap,
  }) {
    return ListTile(
      leading: Icon(icon),
      title: Text(title),
      onTap: onTap,
      horizontalTitleGap: 8,
    );
  }
}

class CallPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Звонки')),
      body: Center(
        child: Text('Список звонков', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class ContactPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Контакты')),
      body: Center(
        child: Text('Список контактов', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}

class SettingsPage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Настройки')),
      body: Center(
        child: Text('Настройки приложения', style: TextStyle(fontSize: 24)),
      ),
    );
  }
}
