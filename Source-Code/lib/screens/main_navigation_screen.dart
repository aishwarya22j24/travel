import 'package:material_ui/material_ui.dart';

import 'about_screen.dart';
import 'home_screen.dart';
import 'my_packing_list_screen.dart';
import 'recommendations_screen.dart';
import 'temperature_selection_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key});

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  double _temperatureCelsius = 4;

  void _selectDestination(int index) {
    setState(() => _selectedIndex = index);
  }

  @override
  Widget build(BuildContext context) {
    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            onStartPacking: () => _selectDestination(1),
            onOpenPackingList: () => _selectDestination(3),
          ),
          TemperatureSelectionScreen(
            temperatureCelsius: _temperatureCelsius,
            onTemperatureChanged: (value) {
              setState(() => _temperatureCelsius = value);
            },
          ),
          RecommendationsScreen(temperatureCelsius: _temperatureCelsius),
          MyPackingListScreen(onStartPacking: () => _selectDestination(1)),
          const AboutScreen(),
        ],
      ),
      bottomNavigationBar: NavigationBar(
        selectedIndex: _selectedIndex,
        onDestinationSelected: _selectDestination,
        destinations: const [
          NavigationDestination(
            key: ValueKey('navigation-home'),
            icon: Icon(Icons.home_outlined),
            selectedIcon: Icon(Icons.home),
            label: 'Home',
          ),
          NavigationDestination(
            key: ValueKey('navigation-temperature'),
            icon: Icon(Icons.thermostat_outlined),
            selectedIcon: Icon(Icons.thermostat),
            label: 'Temp',
          ),
          NavigationDestination(
            key: ValueKey('navigation-recommendations'),
            icon: Icon(Icons.checklist_outlined),
            selectedIcon: Icon(Icons.checklist),
            label: 'Recs',
          ),
          NavigationDestination(
            key: ValueKey('navigation-my-list'),
            icon: Icon(Icons.backpack_outlined),
            selectedIcon: Icon(Icons.backpack),
            label: 'List',
          ),
          NavigationDestination(
            key: ValueKey('navigation-about'),
            icon: Icon(Icons.info_outline),
            selectedIcon: Icon(Icons.info),
            label: 'About',
          ),
        ],
      ),
    );
  }
}
