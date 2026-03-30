import 'dart:convert';
import 'package:dio/dio.dart';
import 'package:hiddify/features/smart_routing/data/default_rules.dart';
import 'package:hiddify/features/smart_routing/model/routing_rules.dart';
import 'package:shared_preferences/shared_preferences.dart';

class RoutingRulesService {
  static const _cacheKey = 'ws_routing_rules_cache';
  static const _apiUrl = 'https://white-stop.com/api/app/routing-rules';

  final Dio _dio;
  final SharedPreferences _prefs;

  RoutingRulesService(this._dio, this._prefs);

  /// Get rules: cached -> remote -> default
  Future<RoutingRules> getRules() async {
    final cached = _prefs.getString(_cacheKey);
    if (cached != null) {
      try {
        return RoutingRules.fromJson(
          jsonDecode(cached) as Map<String, dynamic>,
        );
      } catch (_) {}
    }
    try {
      return await fetchAndCache();
    } catch (_) {
      return defaultRoutingRules;
    }
  }

  /// Fetch from server and cache locally
  Future<RoutingRules> fetchAndCache() async {
    final response = await _dio.get(_apiUrl);
    final data = response.data is String
        ? jsonDecode(response.data as String) as Map<String, dynamic>
        : response.data as Map<String, dynamic>;
    final rules = RoutingRules.fromJson(data);
    await _prefs.setString(_cacheKey, jsonEncode(rules.toJson()));
    return rules;
  }
}
