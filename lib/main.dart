import 'package:flutter/material.dart';
import 'core/theme/app_theme.dart';
import 'widgets/bottom_nav_bar.dart';

void main() {
  runApp(const MyApp());
}

class MyApp extends StatelessWidget {
  const MyApp({super.key});

  @override
  Widget build(BuildContext context) {
    return MaterialApp(
      title: 'Instagram Clone',
      debugShowCheckedModeBanner: false,
      theme: lightTheme,           // switch to darkTheme later if you want
      themeMode: ThemeMode.light,  // or ThemeMode.system for auto dark/light
      home: const MainScreen(),
    );
  }
}

class MainScreen extends StatefulWidget {
  const MainScreen({super.key});

  @override
  State<MainScreen> createState() => _MainScreenState();
}

class _MainScreenState extends State<MainScreen> {
  int _selectedIndex = 0;

  static const List<Widget> _pages = <Widget>[
    FeedPage(),         // index 0 - Home
    Center(child: Text('Search coming soon')),   // 1
    Center(child: Text('Add Post coming soon')), // 2 (we'll replace with real)
    Center(child: Text('Reels coming soon')),    // 3
    ProfilePage(),      // 4 - Profile
  ];

  void _onItemTapped(int index) {
    setState(() {
      _selectedIndex = index;
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: _pages[_selectedIndex],
      bottomNavigationBar: BottomNavBar(
        currentIndex: _selectedIndex,
        onTap: _onItemTapped,
      ),
    );
  }
}