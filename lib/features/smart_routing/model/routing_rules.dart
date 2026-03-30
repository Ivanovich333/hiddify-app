class RoutingRules {
  final int version;
  final List<String> bypassPackages;
  final List<String> bypassDomains;
  final List<String> bypassIps;
  final String updatedAt;

  const RoutingRules({
    required this.version,
    required this.bypassPackages,
    required this.bypassDomains,
    required this.bypassIps,
    required this.updatedAt,
  });

  factory RoutingRules.fromJson(Map<String, dynamic> json) {
    return RoutingRules(
      version: json['version'] as int,
      bypassPackages: List<String>.from(
        (json['bypass_packages'] as List<dynamic>?) ?? <dynamic>[],
      ),
      bypassDomains: List<String>.from(
        (json['bypass_domains'] as List<dynamic>?) ?? <dynamic>[],
      ),
      bypassIps: List<String>.from(
        (json['bypass_ips'] as List<dynamic>?) ?? <dynamic>[],
      ),
      updatedAt: json['updated_at'] as String? ?? '',
    );
  }

  Map<String, dynamic> toJson() => {
        'version': version,
        'bypass_packages': bypassPackages,
        'bypass_domains': bypassDomains,
        'bypass_ips': bypassIps,
        'updated_at': updatedAt,
      };
}
