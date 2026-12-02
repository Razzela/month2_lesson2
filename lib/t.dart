import 'package:flutter/material.dart';

void main() {
  runApp(TelegramApp());
}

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

class HomePage extends StatefulWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;

  const HomePage({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
  });

  @override
  State<HomePage> createState() => HomePageState();
}

class HomePageState extends State<HomePage> {
  int selectedIndex = 0;

  final List<String> pageTitles = ['Telegram', 'Звонки', 'Контакты'];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: Text(pageTitles[selectedIndex]),
        centerTitle: true,

        leading: selectedIndex == 1
            ? IconButton(
                icon: Icon(Icons.arrow_back),
                onPressed: () {
                  setState(() {
                    selectedIndex = 0;
                  });
                },
              )
            : null,
      ),

      body: IndexedStack(
        index: selectedIndex,
        children: [ChatPage(), CallPage(), ContactPage()],
      ),

      drawer: DrawerApp(
        onToggleTheme: widget.onToggleTheme,
        themeMode: widget.themeMode,
        onSelectTab: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
      ),

     
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: selectedIndex,
        onTap: (index) {
          setState(() {
            selectedIndex = index;
          });
        },
        items: [
          BottomNavigationBarItem(icon: Icon(Icons.chat), label: 'Чаты'),
          BottomNavigationBarItem(icon: Icon(Icons.call), label: 'Звонки'),
          BottomNavigationBarItem(
            icon: Icon(Icons.contacts),
            label: 'Контакты',
          ),
        ],
      ),
    );
  }
}

//чаты

class ChatPage extends StatelessWidget {
  final List<Map<String, String>> chats = [
    {
      'name': 'Алексей',
      'message': 'Привет! Как дела?',
      'time': '12:30',
      'letter': 'А',
    },
    {
      'name': 'Flutter Group',
      'message': 'Новое задание 👨‍💻',
      'time': '11:15',
      'letter': 'F',
    },
    {'name': 'Мама', 'message': 'Позвони мне', 'time': '10:02', 'letter': 'М'},
    {
      'name': 'Telegram',
      'message': 'Обновление приложения',
      'time': 'Вчера',
      'letter': 'T',
    },
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.separated(
      padding: EdgeInsets.zero,
      itemCount: chats.length,

      separatorBuilder: (context, index) {
        return Divider(height: 1, thickness: 1, color: Colors.grey.shade400);
      },

      itemBuilder: (context, index) {
        final chat = chats[index];

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 8),

          leading: CircleAvatar(
            radius: 32,
            backgroundColor: Colors.lightBlue.shade200,
            child: Text(
              chat['letter']!,
              style: TextStyle(fontSize: 22, color: Colors.black87),
            ),
          ),

          title: Text(
            chat['name']!,
            style: TextStyle(fontSize: 20, fontWeight: FontWeight.bold),
          ),

          subtitle: Padding(
            padding: EdgeInsets.only(top: 6),
            child: Text(
              chat['message']!,
              style: TextStyle(
                fontSize: 18,
                color: Theme.of(context).textTheme.bodyMedium?.color,
              ),
            ),
          ),

          trailing: Text(
            chat['time']!,
            style: TextStyle(fontSize: 16, color: Colors.grey),
          ),

          isThreeLine: false,
        );
      },
    );
  }
}

class CallPage extends StatelessWidget {
  final List<Map<String, String>> calls = [
    {'name': 'Мама', 'date': 'Сегодня', 'letter': 'М', 'type': 'incoming'},
    {'name': 'Алексей', 'date': 'Вчера', 'letter': 'А', 'type': 'outgoing'},
    {'name': 'Мария', 'date': '20 мая', 'letter': 'М', 'type': 'incoming'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: calls.length,

      itemBuilder: (context, index) {
        final call = calls[index];

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),

          leading: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.lightBlue.shade100,
            child: Text(
              call['letter']!,
              style: TextStyle(fontSize: 22, color: Colors.black87),
            ),
          ),

          title: Text(call['name']!, style: TextStyle(fontSize: 20)),

          subtitle: Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(call['date']!, style: TextStyle(fontSize: 18)),
          ),

          trailing: Icon(
            call['type'] == 'incoming' ? Icons.call_received : Icons.call_made,
            color: Colors.green,
            size: 32,
          ),
        );
      },
    );
  }
}

class ContactPage extends StatelessWidget {
  final List<Map<String, String>> contacts = [
    {'name': 'Алексей', 'phone': '+996 555 123 456', 'letter': 'А'},
    {'name': 'Мама', 'phone': '+996 700 123 456', 'letter': 'М'},
    {'name': 'Мария', 'phone': '+996 500 123 456', 'letter': 'М'},
    {'name': 'Иван', 'phone': '+996 777 123 456', 'letter': 'И'},
  ];

  @override
  Widget build(BuildContext context) {
    return ListView.builder(
      padding: EdgeInsets.symmetric(vertical: 8),
      itemCount: contacts.length,

      itemBuilder: (context, index) {
        final contact = contacts[index];

        return ListTile(
          contentPadding: EdgeInsets.symmetric(horizontal: 16, vertical: 16),

          leading: CircleAvatar(
            radius: 30,
            backgroundColor: Colors.lightBlue.shade100,
            child: Text(
              contact['letter']!,
              style: TextStyle(fontSize: 22, color: Colors.black87),
            ),
          ),

          title: Text(contact['name']!, style: TextStyle(fontSize: 20)),

          subtitle: Padding(
            padding: EdgeInsets.only(top: 8),
            child: Text(contact['phone']!, style: TextStyle(fontSize: 18)),
          ),
        );
      },
    );
  }
}

class DrawerApp extends StatelessWidget {
  final VoidCallback onToggleTheme;
  final ThemeMode themeMode;
  final ValueChanged<int> onSelectTab;

  const DrawerApp({
    super.key,
    required this.onToggleTheme,
    required this.themeMode,
    required this.onSelectTab,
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
                  child: Icon(Icons.person, size: 35, color: telegramBlue),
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
            onTap: () {
              Navigator.pop(context);
              onSelectTab(0);
            },
          ),

          drawerItem(
            context,
            icon: Icons.call,
            title: 'Звонки',
            onTap: () {
              Navigator.pop(context);
              onSelectTab(1);
            },
          ),

          drawerItem(
            context,
            icon: Icons.person_2,
            title: 'Контакты',
            onTap: () {
              Navigator.pop(context);
              onSelectTab(2);
            },
          ),

          Divider(),

          drawerItem(
            context,
            icon: Icons.settings,
            title: 'Настройки',
            onTap: () {
              Navigator.pop(context);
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

          // ПЕРЕКЛЮЧАТЕЛЬ ТЕМЫ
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
