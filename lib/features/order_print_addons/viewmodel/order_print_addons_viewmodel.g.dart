// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_print_addons_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getPrintAddonsHash() => r'f620c0af677705f42e3935a950a095f2a082603e';

/// See also [getPrintAddons].
@ProviderFor(getPrintAddons)
final getPrintAddonsProvider =
    AutoDisposeFutureProvider<List<PackageAddonModel>>.internal(
  getPrintAddons,
  name: r'getPrintAddonsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getPrintAddonsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetPrintAddonsRef
    = AutoDisposeFutureProviderRef<List<PackageAddonModel>>;
String _$getPaymentStatusHash() => r'9c6df953ab3913717f47bf18cd4afa08120f4577';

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

String _$orderPrintAddonsViewmodelHash() =>
    r'6a637bdb1008b87f3fc4583ab4d9966ee11cdd94';

/// See also [OrderPrintAddonsViewmodel].
@ProviderFor(OrderPrintAddonsViewmodel)
final orderPrintAddonsViewmodelProvider = NotifierProvider<
    OrderPrintAddonsViewmodel, OrderPrintAddonsViewmodelStateModel>.internal(
  OrderPrintAddonsViewmodel.new,
  name: r'orderPrintAddonsViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderPrintAddonsViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderPrintAddonsViewmodel
    = Notifier<OrderPrintAddonsViewmodelStateModel>;
String _$orderPrintAddonsSubmissionHash() =>
    r'de4930014459732b0049c645bb12520a17693e03';

/// See also [OrderPrintAddonsSubmission].
@ProviderFor(OrderPrintAddonsSubmission)
final orderPrintAddonsSubmissionProvider =
    AutoDisposeAsyncNotifierProvider<OrderPrintAddonsSubmission, void>.internal(
  OrderPrintAddonsSubmission.new,
  name: r'orderPrintAddonsSubmissionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderPrintAddonsSubmissionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderPrintAddonsSubmission = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
