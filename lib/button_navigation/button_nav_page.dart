import 'package:flutter/material.dart';
import 'package:flutter_learn3/button_navigation/setting_page.dart';

import 'favorite_page.dart';
import 'home_page.dart';

class ButtonNavPage extends StatefulWidget {
  const ButtonNavPage({super.key});

  @override
  State<ButtonNavPage> createState() => _ButtonNavPageState();
}

class _ButtonNavPageState extends State<ButtonNavPage> {
  int _selectedIndex = 0;
  final _pages = [
    const HomePage(),
    const FavoritePage(),
    const SettingPage(),
  ];
  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        backgroundColor: Colors.teal,
        title: const Text('Welcome to the App', style: TextStyle(color: Colors.white)),
      ),
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavigationBar(
        currentIndex: _selectedIndex,
        items: const [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: 'Home',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.favorite),
            label: 'Favorite',
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: 'Settings',
          ),
        ],
        onTap: (index) {
          setState(() {
            _selectedIndex = index;
          });
        },
      ),
    );
  }
}
