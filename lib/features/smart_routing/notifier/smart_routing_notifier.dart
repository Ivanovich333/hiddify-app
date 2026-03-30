import 'package:hiddify/features/smart_routing/data/default_rules.dart';
import 'package:hiddify/features/smart_routing/model/routing_rules.dart';
import 'package:hiddify/features/smart_routing/service/routing_rules_service.dart';
import 'package:shared_preferences/shared_preferences.dart';

class SmartRoutingState {
  final bool enabled;
  final RoutingRules rules;
  final Set<String> userExcludedPackages;
  final Set<String> userAddedPackages;

  const SmartRoutingState({
    required this.enabled,
    required this.rules,
    this.userExcludedPackages = const {},
    this.userAddedPackages = const {},
  });

  List<String> get effectivePackages {
    final base = Set<String>.from(rules.bypassPackages);
    base.removeAll(userExcludedPackages);
    base.addAll(userAddedPackages);
    return base.toList();
  }

  SmartRoutingState copyWith({
    bool? enabled,
    RoutingRules? rules,
    Set<String>? userExcludedPackages,
    Set<String>? userAddedPackages,
  }) {
    return SmartRoutingState(
      enabled: enabled ?? this.enabled,
      rules: rules ?? this.rules,
      userExcludedPackages: userExcludedPackages ?? this.userExcludedPackages,
      userAddedPackages: userAddedPackages ?? this.userAddedPackages,
    );
  }
}

class SmartRoutingNotifier {
  static const _enabledKey = 'ws_smart_routing_enabled';
  static const _excludedKey = 'ws_excluded_packages';
  static const _addedKey = 'ws_added_packages';

  final RoutingRulesService _service;
  final SharedPreferences _prefs;
  SmartRoutingState _state;

  SmartRoutingState get state => _state;

  SmartRoutingNotifier(this._service, this._prefs)
      : _state = const SmartRoutingState(
          enabled: true,
          rules: defaultRoutingRules,
        ) {
    _loadState();
  }

  void _loadState() {
    final enabled = _prefs.getBool(_enabledKey) ?? true;
    final excluded = _prefs.getStringList(_excludedKey)?.toSet() ?? {};
    final added = _prefs.getStringList(_addedKey)?.toSet() ?? {};
    _state = _state.copyWith(
      enabled: enabled,
      userExcludedPackages: excluded,
      userAddedPackages: added,
    );
  }

  void _saveState() {
    _prefs.setBool(_enabledKey, _state.enabled);
    _prefs.setStringList(_excludedKey, _state.userExcludedPackages.toList());
    _prefs.setStringList(_addedKey, _state.userAddedPackages.toList());
  }

  void toggle() {
    _state = _state.copyWith(enabled: !_state.enabled);
    _saveState();
  }

  void setEnabled(bool value) {
    _state = _state.copyWith(enabled: value);
    _saveState();
  }

  Future<void> refreshRules() async {
    final rules = await _service.fetchAndCache();
    _state = _state.copyWith(rules: rules);
  }

  void addBypassApp(String packageName) {
    final added = Set<String>.from(_state.userAddedPackages)..add(packageName);
    _state = _state.copyWith(userAddedPackages: added);
    _saveState();
  }

  void removeBypassApp(String packageName) {
    if (_state.rules.bypassPackages.contains(packageName)) {
      final excluded = Set<String>.from(_state.userExcludedPackages)
        ..add(packageName);
      _state = _state.copyWith(userExcludedPackages: excluded);
    } else {
      final added = Set<String>.from(_state.userAddedPackages)
        ..remove(packageName);
      _state = _state.copyWith(userAddedPackages: added);
    }
    _saveState();
  }
}
