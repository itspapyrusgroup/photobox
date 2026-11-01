// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'system_status_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getSystemStatusHash() => r'e8f887aa3f72287ef37b6426a56c14e66023e236';

/// See also [getSystemStatus].
@ProviderFor(getSystemStatus)
final getSystemStatusProvider =
    AutoDisposeFutureProvider<SystemStatusModel>.internal(
  getSystemStatus,
  name: r'getSystemStatusProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getSystemStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetSystemStatusRef = AutoDisposeFutureProviderRef<SystemStatusModel>;
String _$getPrinterStatusHash() => r'5f7ce23c473b1934813fdd007285471ba7aa4b01';

/// See also [getPrinterStatus].
@ProviderFor(getPrinterStatus)
final getPrinterStatusProvider = AutoDisposeFutureProvider<String>.internal(
  getPrinterStatus,
  name: r'getPrinterStatusProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getPrinterStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetPrinterStatusRef = AutoDisposeFutureProviderRef<String>;
String _$getAppVersionHash() => r'cfc3a8e99736edd9a2b8779888b0b83c6b942a31';

/// See also [getAppVersion].
@ProviderFor(getAppVersion)
final getAppVersionProvider = AutoDisposeFutureProvider<String>.internal(
  getAppVersion,
  name: r'getAppVersionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getAppVersionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetAppVersionRef = AutoDisposeFutureProviderRef<String>;
String _$getOperatingSystemVersionHash() =>
    r'0235f4f9c56cc290cc2d02ca3306840498896d00';

/// See also [getOperatingSystemVersion].
@ProviderFor(getOperatingSystemVersion)
final getOperatingSystemVersionProvider = AutoDisposeProvider<String>.internal(
  getOperatingSystemVersion,
  name: r'getOperatingSystemVersionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getOperatingSystemVersionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetOperatingSystemVersionRef = AutoDisposeProviderRef<String>;
String _$networkStatusViewmodelHash() =>
    r'bed50c2fa55c732e95e57209f6db551929c687ff';

/// Copied from Dart SDK
class _SystemHash {
  _SystemHash._();

  static int combine(int hash, int value) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + value);
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x0007ffff & hash) << 10));
    return hash ^ (hash >> 6);
  }

  static int finish(int hash) {
    // ignore: parameter_assignments
    hash = 0x1fffffff & (hash + ((0x03ffffff & hash) << 3));
    // ignore: parameter_assignments
    hash = hash ^ (hash >> 11);
    return 0x1fffffff & (hash + ((0x00003fff & hash) << 15));
  }
}

abstract class _$NetworkStatusViewmodel
    extends BuildlessAutoDisposeAsyncNotifier<NetworkStatusModel> {
  late final NetworkType type;

  FutureOr<NetworkStatusModel> build(
    NetworkType type,
  );
}

/// See also [NetworkStatusViewmodel].
@ProviderFor(NetworkStatusViewmodel)
const networkStatusViewmodelProvider = NetworkStatusViewmodelFamily();

/// See also [NetworkStatusViewmodel].
class NetworkStatusViewmodelFamily
    extends Family<AsyncValue<NetworkStatusModel>> {
  /// See also [NetworkStatusViewmodel].
  const NetworkStatusViewmodelFamily();

  /// See also [NetworkStatusViewmodel].
  NetworkStatusViewmodelProvider call(
    NetworkType type,
  ) {
    return NetworkStatusViewmodelProvider(
      type,
    );
  }

  @override
  NetworkStatusViewmodelProvider getProviderOverride(
    covariant NetworkStatusViewmodelProvider provider,
  ) {
    return call(
      provider.type,
    );
  }

  static const Iterable<ProviderOrFamily>? _dependencies = null;

  @override
  Iterable<ProviderOrFamily>? get dependencies => _dependencies;

  static const Iterable<ProviderOrFamily>? _allTransitiveDependencies = null;

  @override
  Iterable<ProviderOrFamily>? get allTransitiveDependencies =>
      _allTransitiveDependencies;

  @override
  String? get name => r'networkStatusViewmodelProvider';
}

/// See also [NetworkStatusViewmodel].
class NetworkStatusViewmodelProvider
    extends AutoDisposeAsyncNotifierProviderImpl<NetworkStatusViewmodel,
        NetworkStatusModel> {
  /// See also [NetworkStatusViewmodel].
  NetworkStatusViewmodelProvider(
    NetworkType type,
  ) : this._internal(
          () => NetworkStatusViewmodel()..type = type,
          from: networkStatusViewmodelProvider,
          name: r'networkStatusViewmodelProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$networkStatusViewmodelHash,
          dependencies: NetworkStatusViewmodelFamily._dependencies,
          allTransitiveDependencies:
              NetworkStatusViewmodelFamily._allTransitiveDependencies,
          type: type,
        );

  NetworkStatusViewmodelProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.type,
  }) : super.internal();

  final NetworkType type;

  @override
  FutureOr<NetworkStatusModel> runNotifierBuild(
    covariant NetworkStatusViewmodel notifier,
  ) {
    return notifier.build(
      type,
    );
  }

  @override
  Override overrideWith(NetworkStatusViewmodel Function() create) {
    return ProviderOverride(
      origin: this,
      override: NetworkStatusViewmodelProvider._internal(
        () => create()..type = type,
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        type: type,
      ),
    );
  }

  @override
  AutoDisposeAsyncNotifierProviderElement<NetworkStatusViewmodel,
      NetworkStatusModel> createElement() {
    return _NetworkStatusViewmodelProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is NetworkStatusViewmodelProvider && other.type == type;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, type.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin NetworkStatusViewmodelRef
    on AutoDisposeAsyncNotifierProviderRef<NetworkStatusModel> {
  /// The parameter `type` of this provider.
  NetworkType get type;
}

class _NetworkStatusViewmodelProviderElement
    extends AutoDisposeAsyncNotifierProviderElement<NetworkStatusViewmodel,
        NetworkStatusModel> with NetworkStatusViewmodelRef {
  _NetworkStatusViewmodelProviderElement(super.provider);

  @override
  NetworkType get type => (origin as NetworkStatusViewmodelProvider).type;
}

String _$systemMonitoringViewmodelHash() =>
    r'6986bc9c4a39c757038bedd7c41d343bda8ff1f0';

/// See also [SystemMonitoringViewmodel].
@ProviderFor(SystemMonitoringViewmodel)
final systemMonitoringViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<SystemMonitoringViewmodel, void>.internal(
  SystemMonitoringViewmodel.new,
  name: r'systemMonitoringViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$systemMonitoringViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$SystemMonitoringViewmodel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
