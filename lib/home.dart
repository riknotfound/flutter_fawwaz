import 'package:flutter/material.dart';
import 'package:flutter_application_1/profil.dart';

class HomePage extends StatefulWidget {
  const HomePage({super.key});

  @override
  State<HomePage> createState() => _HomePageState();
}

class _HomePageState extends State<HomePage> {
  int _selectedindex = 0;

  final List<Widget> _halaman = const [
    Center(
      child: Text('Halaman Beranda'),
    ),
    Center(
      child: Text('Hakaman Bookmark'),
    ),
    Center(
      child: Text('Halaman Cart'),
    ),
    ProfilePage(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text('Rik Store'),
      ),
      body: _halaman[_selectedindex],
      bottomNavigationBar: NavigationBar(
          animationDuration: const Duration(
            milliseconds: 300,
          ),
          selectedIndex: _selectedindex,
          onDestinationSelected: (index) {
            setState(() {
              _selectedindex = index;
            });
          },
          destinations: const [
            NavigationDestination(
              icon: Icon(Icons.home_outlined),
              selectedIcon: Icon(Icons.home_rounded),
              label: 'Beranda',
            ),
            NavigationDestination(
                icon: Icon(Icons.bookmark_border_outlined),
                selectedIcon: Icon(Icons.bookmark_rounded),
                label: 'Bookmark'),
            NavigationDestination(
                icon: Icon(Icons.shopping_bag_outlined),
                selectedIcon: Icon(Icons.shopping_bag),
                label: 'Cart'),
            NavigationDestination(
                icon: Icon(Icons.person_outline_rounded),
                selectedIcon: Icon(Icons.person_rounded),
                label: 'Profile'),
          ]),
    );
  }
}