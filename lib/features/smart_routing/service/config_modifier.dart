import 'package:hiddify/singbox/model/singbox_rule.dart';
import '../model/routing_rules.dart';

/// Builds SingboxRule objects for bypass routing from our routing rules.
class SmartRoutingConfigModifier {
  /// Convert bypass domains and IPs into SingboxRule objects with
  /// [RuleOutbound.bypass] so the traffic goes direct (not through VPN).
  static List<SingboxRule> buildBypassRules(RoutingRules rules) {
    final result = <SingboxRule>[];

    // Domain bypass rule — comma-separated (sing-box format).
    // Convert "*.example.com" wildcard to bare "example.com" for
    // domain_suffix matching used by sing-box.
    if (rules.bypassDomains.isNotEmpty) {
      final domains = rules.bypassDomains
          .map((d) => d.startsWith('*.') ? d.substring(2) : d)
          .join(',');
      result.add(SingboxRule(
        domains: domains,
        outbound: RuleOutbound.bypass,
      ));
    }

    // IP bypass rule
    if (rules.bypassIps.isNotEmpty) {
      result.add(SingboxRule(
        ip: rules.bypassIps.join(','),
        outbound: RuleOutbound.bypass,
      ));
    }

    return result;
  }
}
