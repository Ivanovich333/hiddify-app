import 'package:dio/dio.dart';

class VersionService {
  static const _url = 'https://white-stop.com/api/app/version';
  final Dio _dio;

  VersionService(this._dio);

  Future<VersionInfo> check(String currentVersion) async {
    try {
      final response = await _dio.get(_url);
      final data = response.data as Map<String, dynamic>;
      return VersionInfo(
        latest: data['latest'] as String? ?? currentVersion,
        minSupported: data['min_supported'] as String? ?? '1.0.0',
        updateUrl: data['update_url'] as String? ?? 'https://white-stop.com/download',
        currentVersion: currentVersion,
      );
    } catch (_) {
      return VersionInfo(
        latest: currentVersion,
        minSupported: '1.0.0',
        updateUrl: 'https://white-stop.com/download',
        currentVersion: currentVersion,
      );
    }
  }
}

class VersionInfo {
  final String latest;
  final String minSupported;
  final String updateUrl;
  final String currentVersion;

  VersionInfo({
    required this.latest,
    required this.minSupported,
    required this.updateUrl,
    required this.currentVersion,
  });

  bool get updateAvailable => _compare(currentVersion, latest) < 0;
  bool get forceUpdate => _compare(currentVersion, minSupported) < 0;

  static int _compare(String a, String b) {
    final pa = a.split('.').map(int.tryParse).toList();
    final pb = b.split('.').map(int.tryParse).toList();
    for (var i = 0; i < 3; i++) {
      final va = i < pa.length ? (pa[i] ?? 0) : 0;
      final vb = i < pb.length ? (pb[i] ?? 0) : 0;
      if (va != vb) return va.compareTo(vb);
    }
    return 0;
  }
}
