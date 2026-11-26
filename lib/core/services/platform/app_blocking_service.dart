import 'package:flutter/foundation.dart';

/// Honest capability states. Blocking is never simulated.
enum BlockingStatus {
  /// Native implementation does not exist yet (Milestone 4).
  notImplemented,
  unsupported,
  requiresPermission,
  requiresEntitlement,
  ready,
}

@immutable
class BlockingCapability {
  const BlockingCapability(this.status, this.message);
  final BlockingStatus status;
  final String message;
}

/// Platform-neutral contract. Android (Kotlin) and iOS (Swift) implementations
/// are bridged through the MethodChannel [channelName] in Milestone 4.
abstract class AppBlockingService {
  static const String channelName = 'focusfree/app_blocking';

  Future<BlockingCapability> getCapability();
}

/// Used until native code exists. Reports the truth: nothing is blocked.
class NotImplementedAppBlockingService implements AppBlockingService {
  const NotImplementedAppBlockingService(this.platformName);
  final String platformName;

  @override
  Future<BlockingCapability> getCapability() async => BlockingCapability(
        BlockingStatus.notImplemented,
        'App blocking is not built yet on $platformName. '
        'Focus sessions will still work without blocking.',
      );
}

AppBlockingService createAppBlockingService() {
  final String name = switch (defaultTargetPlatform) {
    TargetPlatform.android => 'Android',
    TargetPlatform.iOS => 'iOS',
    _ => 'this platform',
  };
  return NotImplementedAppBlockingService(name);
}
