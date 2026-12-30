import 'dart:convert';

import 'package:shared_preferences/shared_preferences.dart';

import '../data/temperature_bands.dart';
import '../models/packing_checklist_item.dart';

class PersistedAppState {
  const PersistedAppState({
    this.temperatureBandId,
    this.checklistItems = const [],
    this.recoveredFromInvalidData = false,
  });

  final String? temperatureBandId;
  final List<PackingChecklistItem> checklistItems;
  final bool recoveredFromInvalidData;

  Map<String, Object?> toJson() => {
    'temperatureBandId': temperatureBandId,
    'checklistItems': checklistItems.map((item) => item.toJson()).toList(),
  };

  factory PersistedAppState.fromJson(Map<String, dynamic> json) {
    final temperatureBandId = json['temperatureBandId'];
    final rawChecklistItems = json['checklistItems'] ?? const [];
    if ((temperatureBandId != null && temperatureBandId is! String) ||
        rawChecklistItems is! List) {
      throw const FormatException('Invalid saved packing data.');
    }

    return PersistedAppState(
      temperatureBandId: temperatureBandId as String?,
      checklistItems: rawChecklistItems.map((rawItem) {
        if (rawItem is! Map) {
          throw const FormatException('Invalid saved checklist item.');
        }
        return PackingChecklistItem.fromJson(
          Map<String, dynamic>.from(rawItem),
        );
      }).toList(),
    );
  }
}

class AppPersistenceService {
  AppPersistenceService({Future<SharedPreferences> Function()? preferences})
    : _preferences = preferences ?? SharedPreferences.getInstance;

  static const _stateKey = 'altitude_pack_state';

  final Future<SharedPreferences> Function() _preferences;

  Future<PersistedAppState> load() async {
    final preferences = await _preferences();
    final encodedState = preferences.getString(_stateKey);
    if (encodedState == null) return const PersistedAppState();

    try {
      final decodedState = jsonDecode(encodedState);
      if (decodedState is! Map<String, dynamic>) {
        throw const FormatException('Invalid saved packing data.');
      }

      final state = PersistedAppState.fromJson(decodedState);
      if (state.temperatureBandId != null &&
          !defaultTemperatureBands.any(
            (band) => band.id == state.temperatureBandId,
          )) {
        throw const FormatException('Unknown saved temperature band.');
      }
      return state;
    } on FormatException {
      final removed = await preferences.remove(_stateKey);
      if (!removed && preferences.containsKey(_stateKey)) {
        throw StateError('Unable to clear invalid saved packing data.');
      }
      return const PersistedAppState(recoveredFromInvalidData: true);
    }
  }

  Future<void> save(PersistedAppState state) async {
    final preferences = await _preferences();
    final saved = await preferences.setString(
      _stateKey,
      jsonEncode(state.toJson()),
    );
    if (!saved) throw StateError('Unable to save packing data.');
  }
}
