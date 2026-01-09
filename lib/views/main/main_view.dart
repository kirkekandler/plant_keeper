import 'package:flutter/material.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:plant_keeper/views/tabs/garden/garden_view.dart';
import 'package:plant_keeper/views/tabs/settings/settings_view.dart';
import '../constants/strings.dart';
import '../tabs/search/search_view.dart';

class MainView extends ConsumerStatefulWidget {
  const MainView({super.key});

  @override
  ConsumerState<ConsumerStatefulWidget> createState() => _MainViewState();
}

class _MainViewState extends ConsumerState<MainView> {
  int _currentIndex = 0;
  final List<Widget> screens = [
    GardenView(),
    SearchView(),
    SettingsView(),
  ];

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      appBar: AppBar(
        title: const Text(Strings.appName),
      ),
      body: screens[_currentIndex],
      bottomNavigationBar: BottomNavigationBar(
        type: BottomNavigationBarType.fixed,
        showSelectedLabels: false,
        showUnselectedLabels: false,
        currentIndex: _currentIndex,
        onTap: (index) {
          setState(() {
            _currentIndex = index;
          });
        },
        unselectedItemColor: Colors.black,
        selectedItemColor: Colors.blue,
        items: [
          BottomNavigationBarItem(
            icon: Icon(Icons.home),
            label: Strings.myGarden,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.search),
            label: Strings.search,
          ),
          BottomNavigationBarItem(
            icon: Icon(Icons.settings),
            label: Strings.settings,
          ),
        ],
      ),
    );
  }
}
