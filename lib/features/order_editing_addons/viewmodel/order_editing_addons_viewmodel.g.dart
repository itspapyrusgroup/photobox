// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_editing_addons_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getEditingTimerAddonsHash() =>
    r'cecc7e0483d9bad5200dc985a8ab400f63d4de22';

/// See also [getEditingTimerAddons].
@ProviderFor(getEditingTimerAddons)
final getEditingTimerAddonsProvider =
    AutoDisposeFutureProvider<List<PackageAddonModel>>.internal(
  getEditingTimerAddons,
  name: r'getEditingTimerAddonsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getEditingTimerAddonsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetEditingTimerAddonsRef
    = AutoDisposeFutureProviderRef<List<PackageAddonModel>>;
String _$getPaymentStatusHash() => r'd2873d5837b938cde325ac59215dac1aabef8c63';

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

/// See also [getPaymentStatus].
@ProviderFor(getPaymentStatus)
const getPaymentStatusProvider = GetPaymentStatusFamily();

/// See also [getPaymentStatus].
class GetPaymentStatusFamily extends Family<AsyncValue<PaymentStatus>> {
  /// See also [getPaymentStatus].
  const GetPaymentStatusFamily();

  /// See also [getPaymentStatus].
  GetPaymentStatusProvider call(
    String referenceId,
  ) {
    return GetPaymentStatusProvider(
      referenceId,
    );
  }

  @override
  GetPaymentStatusProvider getProviderOverride(
    covariant GetPaymentStatusProvider provider,
  ) {
    return call(
      provider.referenceId,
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
  String? get name => r'getPaymentStatusProvider';
}

/// See also [getPaymentStatus].
class GetPaymentStatusProvider
    extends AutoDisposeFutureProvider<PaymentStatus> {
  /// See also [getPaymentStatus].
  GetPaymentStatusProvider(
    String referenceId,
  ) : this._internal(
          (ref) => getPaymentStatus(
            ref as GetPaymentStatusRef,
            referenceId,
          ),
          from: getPaymentStatusProvider,
          name: r'getPaymentStatusProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getPaymentStatusHash,
          dependencies: GetPaymentStatusFamily._dependencies,
          allTransitiveDependencies:
              GetPaymentStatusFamily._allTransitiveDependencies,
          referenceId: referenceId,
        );

  GetPaymentStatusProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.referenceId,
  }) : super.internal();

  final String referenceId;

  @override
  Override overrideWith(
    FutureOr<PaymentStatus> Function(GetPaymentStatusRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetPaymentStatusProvider._internal(
        (ref) => create(ref as GetPaymentStatusRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        referenceId: referenceId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PaymentStatus> createElement() {
    return _GetPaymentStatusProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetPaymentStatusProvider &&
        other.referenceId == referenceId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, referenceId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetPaymentStatusRef on AutoDisposeFutureProviderRef<PaymentStatus> {
  /// The parameter `referenceId` of this provider.
  String get referenceId;
}

class _GetPaymentStatusProviderElement
    extends AutoDisposeFutureProviderElement<PaymentStatus>
    with GetPaymentStatusRef {
  _GetPaymentStatusProviderElement(super.provider);

  @override
  String get referenceId => (origin as GetPaymentStatusProvider).referenceId;
}

String _$orderEditingAddonsViewmodelHash() =>
    r'7a1540fc59f72bb49e89824e795ab2f0e4f36290';

/// See also [OrderEditingAddonsViewmodel].
@ProviderFor(OrderEditingAddonsViewmodel)
final orderEditingAddonsViewmodelProvider = AutoDisposeNotifierProvider<
    OrderEditingAddonsViewmodel,
    OrderEditingAddonsViewmodelStateModel>.internal(
  OrderEditingAddonsViewmodel.new,
  name: r'orderEditingAddonsViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderEditingAddonsViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderEditingAddonsViewmodel
    = AutoDisposeNotifier<OrderEditingAddonsViewmodelStateModel>;
String _$orderEditingAddonsSubmissionHash() =>
    r'6c71310f71b405a3ef9f02adabe79b631b1086a9';

/// See also [OrderEditingAddonsSubmission].
@ProviderFor(OrderEditingAddonsSubmission)
final orderEditingAddonsSubmissionProvider = AutoDisposeAsyncNotifierProvider<
    OrderEditingAddonsSubmission, void>.internal(
  OrderEditingAddonsSubmission.new,
  name: r'orderEditingAddonsSubmissionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderEditingAddonsSubmissionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderEditingAddonsSubmission = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
