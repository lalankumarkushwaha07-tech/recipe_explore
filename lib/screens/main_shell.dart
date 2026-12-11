import 'package:flutter/material.dart';

import 'about_screen.dart';
import 'favorites_screen.dart';
import 'home_screen.dart';
import 'search_screen.dart';

/// The app frame: app bar and the bottom navigation bar with three tabs.
class MainShell extends StatefulWidget {
  const MainShell({super.key});

  @override
  State<MainShell> createState() => _MainShellState();
}

class _MainShellState extends State<MainShell> {
  static const int _favoritesTab = 2;

  int _selectedIndex = 0;

  // Changing this value gives the Favorites screen a new key, so it is
  // rebuilt and reloads the saved list every time its tab is opened.
  int _favoritesVersion = 0;

  void _onTabSelected(int index) {
    setState(() {
      _selectedIndex = index;
      if (index == _favoritesTab) {
        _favoritesVersion++;
      }
    });
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        // Personalization: change this to your own app name.
        title: const Text('Recipe Explorer'),
        actions: [
          IconButton(
            tooltip: 'About',
            icon: const Icon(Icons.info_outline),
            onPressed: () {
              Navigator.of(context).push(
                MaterialPageRoute(builder: (_) => const AboutScreen()),
              );
            },
          ),
        ],
      ),
      // IndexedStack keeps each tab's state when you switch tabs.
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          const HomeScreen(),
          const SearchScreen(),
          FavoritesScreen(key: ValueKey(_favoritesVersion)),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _onTabSelected,
        destinations: const [
          NavigationDestination(
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            icon: Icon(Icons.search),
            label: 'Search',
          ),
          NavigationDestination(
            icon: Icon(Icons.favorite_border),
            selectedIcon: Icon(Icons.favorite),
            label: 'Favorites',
          ),
        ],
      ),
    );
  }
}
