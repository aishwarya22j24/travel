import 'package:material_ui/material_ui.dart';

import '../data/temperature_bands.dart';
import '../models/clothing_suggestion.dart';
import '../models/packing_category.dart';
import '../models/packing_checklist_item.dart';
import '../models/temperature_band.dart';
import '../services/app_persistence_service.dart';
import 'about_screen.dart';
import 'home_screen.dart';
import 'my_packing_list_screen.dart';
import 'recommendations_screen.dart';
import 'temperature_selection_screen.dart';

class MainNavigationScreen extends StatefulWidget {
  const MainNavigationScreen({super.key, this.persistence});

  final AppPersistenceService? persistence;

  @override
  State<MainNavigationScreen> createState() => _MainNavigationScreenState();
}

class _MainNavigationScreenState extends State<MainNavigationScreen> {
  int _selectedIndex = 0;
  TemperatureBand? _selectedBand;
  List<PackingChecklistItem> _checklistItems = [];
  late final AppPersistenceService _persistence =
      widget.persistence ?? AppPersistenceService();
  Future<void> _pendingSave = Future<void>.value();
  bool _isLoading = true;
  Object? _loadError;

  @override
  void initState() {
    super.initState();
    _restoreState();
  }

  Future<void> _restoreState() async {
    try {
      final savedState = await _persistence.load();
      final temperatureBandId = savedState.temperatureBandId;
      final restoredBand = temperatureBandId == null
          ? null
          : defaultTemperatureBands.firstWhere(
              (band) => band.id == temperatureBandId,
              orElse: () => throw FormatException(
                'Unknown temperature band: $temperatureBandId',
              ),
            );
      if (!mounted) return;
      setState(() {
        _selectedBand = restoredBand;
        _checklistItems = savedState.checklistItems;
        _isLoading = false;
        _loadError = null;
      });
      if (savedState.recoveredFromInvalidData) {
        WidgetsBinding.instance.addPostFrameCallback((_) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(
              content: Text(
                'Saved packing data was invalid. A new list was started.',
              ),
            ),
          );
        });
      }
    } catch (error) {
      if (!mounted) return;
      setState(() {
        _isLoading = false;
        _loadError = error;
      });
    }
  }

  void _retryRestore() {
    setState(() {
      _isLoading = true;
      _loadError = null;
    });
    _restoreState();
  }

  void _saveState() {
    final savedState = PersistedAppState(
      temperatureBandId: _selectedBand?.id,
      checklistItems: List.unmodifiable(_checklistItems),
    );
    _pendingSave = _pendingSave
        .then((_) => _persistence.save(savedState))
        .catchError((Object error) {
          if (!mounted) return;
          ScaffoldMessenger.of(context).showSnackBar(
            SnackBar(content: Text('Could not save packing data: $error')),
          );
        });
  }

  String _normalizedName(String name) {
    return name.trim().toLowerCase().replaceAll(RegExp(r'\s+'), ' ');
  }

  void _selectDestination(int index) {
    setState(() {
      _selectedIndex = index == 2 && _selectedBand == null ? 1 : index;
    });
  }

  void _continueToRecommendations() {
    if (_selectedBand == null) return;
    _selectDestination(2);
  }

  void _generateChecklist(List<ClothingSuggestion> suggestions) {
    final customItems = _checklistItems.where((item) => item.isCustom).toList();
    final checkedByName = {
      for (final item in _checklistItems)
        _normalizedName(item.name): item.isChecked,
    };
    final seenNames = {
      for (final item in customItems) _normalizedName(item.name),
    };
    final generatedItems = <PackingChecklistItem>[];

    for (final suggestion in suggestions) {
      final normalizedName = _normalizedName(suggestion.name);
      if (!seenNames.add(normalizedName)) continue;

      generatedItems.add(
        PackingChecklistItem(
          name: suggestion.name,
          description: suggestion.description,
          category: suggestion.category,
          isCustom: false,
          isChecked: checkedByName[normalizedName] ?? false,
        ),
      );
    }

    setState(() {
      _checklistItems = [...customItems, ...generatedItems];
    });
    _saveState();
  }

  bool _addCustomItem(String name, PackingCategory category) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) return false;

    final normalizedName = _normalizedName(trimmedName);
    final alreadyExists = _checklistItems.any(
      (item) => _normalizedName(item.name) == normalizedName,
    );
    if (alreadyExists) return false;

    setState(() {
      _checklistItems = [
        ..._checklistItems,
        PackingChecklistItem(
          name: trimmedName,
          description: 'Added by you.',
          category: category,
          isCustom: true,
        ),
      ];
    });
    _saveState();
    return true;
  }

  bool _editChecklistItem(
    String originalName,
    String name,
    PackingCategory category,
  ) {
    final trimmedName = name.trim();
    if (trimmedName.isEmpty) return false;

    final normalizedOriginalName = _normalizedName(originalName);
    final normalizedName = _normalizedName(trimmedName);
    final itemIndex = _checklistItems.indexWhere(
      (item) => _normalizedName(item.name) == normalizedOriginalName,
    );
    if (itemIndex == -1) return false;

    final nameAlreadyExists = _checklistItems.asMap().entries.any(
      (entry) =>
          entry.key != itemIndex &&
          _normalizedName(entry.value.name) == normalizedName,
    );
    if (nameAlreadyExists) return false;

    setState(() {
      _checklistItems = List<PackingChecklistItem>.of(_checklistItems)
        ..[itemIndex] = _checklistItems[itemIndex].copyWith(
          name: trimmedName,
          category: category,
          isCustom: true,
        );
    });
    _saveState();
    return true;
  }

  int? _removeChecklistItem(PackingChecklistItem item) {
    final normalizedName = _normalizedName(item.name);
    final itemIndex = _checklistItems.indexWhere(
      (candidate) => _normalizedName(candidate.name) == normalizedName,
    );
    if (itemIndex == -1) return null;

    setState(() => _checklistItems.removeAt(itemIndex));
    _saveState();
    return itemIndex;
  }

  bool _restoreChecklistItem(PackingChecklistItem item, int originalIndex) {
    final normalizedName = _normalizedName(item.name);
    if (_checklistItems.any(
      (candidate) => _normalizedName(candidate.name) == normalizedName,
    )) {
      return false;
    }

    setState(() {
      final insertionIndex = originalIndex > _checklistItems.length
          ? _checklistItems.length
          : originalIndex;
      _checklistItems.insert(insertionIndex, item);
    });
    _saveState();
    return true;
  }

  void _toggleChecklistItem(String name) {
    final normalizedName = _normalizedName(name);
    setState(() {
      _checklistItems = _checklistItems.map((item) {
        if (_normalizedName(item.name) != normalizedName) return item;
        return item.copyWith(isChecked: !item.isChecked);
      }).toList();
    });
    _saveState();
  }

  void _resetChecklist() {
    setState(() => _checklistItems = []);
    _saveState();
  }

  @override
  Widget build(BuildContext context) {
    if (_isLoading) {
      return const Scaffold(body: Center(child: CircularProgressIndicator()));
    }
    if (_loadError != null) {
      return Scaffold(
        body: Center(
          child: Padding(
            padding: const EdgeInsets.all(24),
            child: Column(
              mainAxisSize: MainAxisSize.min,
              children: [
                const Text('Saved packing data could not be loaded.'),
                const SizedBox(height: 16),
                FilledButton(
                  onPressed: _retryRestore,
                  child: const Text('Try again'),
                ),
              ],
            ),
          ),
        ),
      );
    }

    return Scaffold(
      body: IndexedStack(
        index: _selectedIndex,
        children: [
          HomeScreen(
            onStartPacking: () => _selectDestination(1),
            onOpenPackingList: () => _selectDestination(3),
          ),
          TemperatureSelectionScreen(
            selectedBand: _selectedBand,
            onBandSelected: (band) {
              setState(() => _selectedBand = band);
              _saveState();
            },
            onContinue: _continueToRecommendations,
          ),
          RecommendationsScreen(
            temperatureBand: _selectedBand,
            onGenerateChecklist: _generateChecklist,
          ),
          MyPackingListScreen(
            items: _checklistItems,
            onStartPacking: () => _selectDestination(1),
            onAddCustomItem: _addCustomItem,
            onEditItem: _editChecklistItem,
            onRemoveItem: _removeChecklistItem,
            onRestoreItem: _restoreChecklistItem,
            onToggleItem: _toggleChecklistItem,
            onReset: _resetChecklist,
          ),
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
