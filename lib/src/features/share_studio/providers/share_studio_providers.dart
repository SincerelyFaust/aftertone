import 'package:aftertone/src/core/providers/core_providers.dart';
import 'package:aftertone/src/features/share_studio/services/share_service.dart';
import 'package:flutter_riverpod/flutter_riverpod.dart';

final shareServiceProvider = Provider<ShareService>(
  (ref) => ShareService(ref.watch(appPermissionServiceProvider)),
);
