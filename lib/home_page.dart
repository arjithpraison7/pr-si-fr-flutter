import 'package:flutter/material.dart';
import 'package:pr_si_fr_app/pages/glaube/glaube_page.dart';
import 'package:pr_si_fr_app/pages/menschen/menschen.dart';
import 'package:pr_si_fr_app/pages/aktuelles/aktuelles.dart';
import 'package:pr_si_fr_app/pages/pfarrheim/pfarrheim.dart';
import 'package:pr_si_fr_app/pages/begegnung/begegnung.dart';
import 'main.dart';

class HomePage extends StatefulWidget {
  @override
  _HomePageState createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedIndex = 0;

  // Updated pages with the new GlaubePage
  final List<Widget> _pages = [
    AktuellesPage(),
    GlaubePage(), // Updated Glaube Page with Sidebar
    PfarrheimPage(),
    BegegnungPage(),
    MenschenPage()
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  void _showThemeDialog() {
    showDialog(
      context: context,
      builder: (context) => AlertDialog(
        title: const Text('Theme Auswählen'),
        content: Column(
          mainAxisSize: MainAxisSize.min,
          children: [
            ListTile(
              leading: const Icon(Icons.brightness_auto),
              title: const Text('System'),
              onTap: () {
                MyApp.of(context)?.toggleTheme(ThemeMode.system);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.light_mode),
              title: const Text('Hell'),
              onTap: () {
                MyApp.of(context)?.toggleTheme(ThemeMode.light);
                Navigator.pop(context);
              },
            ),
            ListTile(
              leading: const Icon(Icons.dark_mode),
              title: const Text('Dunkel'),
              onTap: () {
                MyApp.of(context)?.toggleTheme(ThemeMode.dark);
                Navigator.pop(context);
              },
            ),
          ],
        ),
      ),
    );
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('PR Siegen-Freudenberg'),
        actions: [
          IconButton(
            icon: const Icon(Icons.brightness_6),
            onPressed: _showThemeDialog,
            tooltip: 'Theme wechseln',
          ),
        ],
      ),
      body: IndexedStack(
        index: _selectedIndex,
        children: _pages,
      ),
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
        type: BottomNavigationBarType.fixed,
        items: const [
          BottomNavigationBarItem(icon: Icon(Icons.newspaper), label: 'Aktuelles'),
          BottomNavigationBarItem(icon: Icon(Icons.favorite), label: 'Glaube'),
          BottomNavigationBarItem(icon: Icon(Icons.location_city), label: 'Pfarreien'),
          BottomNavigationBarItem(icon: Icon(Icons.people), label: 'Begegnung'),
          BottomNavigationBarItem(icon: Icon(Icons.person), label: 'Menschen'),
        ],
      ),
    );
  }
}
