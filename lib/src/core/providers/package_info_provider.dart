import 'package:flutter_riverpod/flutter_riverpod.dart';
import 'package:package_info_plus/package_info_plus.dart';

/// Installed application metadata, initialized before runApp.
final packageInfoProvider = Provider<PackageInfo>(
  (ref) => throw StateError('PackageInfo must be initialized before runApp.'),
);
