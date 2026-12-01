import 'package:flutter/material.dart';

class TelegramApp extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      debugShowCheckedModeBanner: false,
      theme: ThemeData(
        useMaterial3: true,
        scaffoldBackgroundColor: Colors.grey.shade200,
        colorSchemeSeed: Color(0xFF2AABEE),
        drawerTheme: DrawerThemeData(backgroundColor: Colors.white),
      ),
      home: HomePage(),
    );
  }
}

class HomePage extends StatelessWidget {
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(title: Text('Телеграм')),
      body: Center(child: Text('Чаты', style: TextStyle(fontSize: 24))),
      drawer: DrawerApp(),
    );
  }
}

class DrawerApp extends StatelessWidget {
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
            title: 'Чаты  ',
            onTap: () => Navigator.pop(context),
          ),
          drawerItem(context,
           icon: Icons.call,
            title: 'Звонки', 
            onTap: (){
              Navigator.push(context,
               MaterialPageRoute(builder: (_)=>CallPage()));
            }),

            drawerItem(context,
           icon: Icons.person_2,
            title: 'Контакты', 
            onTap: (){
              Navigator.push(context,
               MaterialPageRoute(builder: (_)=>ContactPage()));
            }),
            Divider(),
            drawerItem(context,
           icon: Icons.settings,
            title: 'Настройки', 
            onTap: (){
            }),
            drawerItem(context,
           icon: Icons.help,
            title: 'Служба поддержки', 
            onTap: (){
            })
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
      leading: Icon(icon, color: Colors.black),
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



