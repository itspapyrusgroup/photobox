// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'order_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getServicePackagesHash() =>
    r'38a45bcff76d27a858136fa0d16a425cf5da82c0';

/// See also [getServicePackages].
@ProviderFor(getServicePackages)
final getServicePackagesProvider =
    AutoDisposeFutureProvider<List<ServicePackageModel>>.internal(
  getServicePackages,
  name: r'getServicePackagesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getServicePackagesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetServicePackagesRef
    = AutoDisposeFutureProviderRef<List<ServicePackageModel>>;
String _$getAddonsHash() => r'1e0044b5e56bc37bfff395646cf86239e53c1343';

/// See also [getAddons].
@ProviderFor(getAddons)
final getAddonsProvider = AutoDisposeFutureProvider<List<AddonModel>>.internal(
  getAddons,
  name: r'getAddonsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getAddonsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetAddonsRef = AutoDisposeFutureProviderRef<List<AddonModel>>;
String _$getPaymentMethodsHash() => r'df1074b962039f8959cf0d90ac229695179f0b82';

/// See also [getPaymentMethods].
@ProviderFor(getPaymentMethods)
final getPaymentMethodsProvider =
    AutoDisposeFutureProvider<PaymentMethodsModel>.internal(
  getPaymentMethods,
  name: r'getPaymentMethodsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getPaymentMethodsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetPaymentMethodsRef
    = AutoDisposeFutureProviderRef<PaymentMethodsModel>;
String _$getPromotionsHash() => r'83ed57a4d12175e168b79cd2f355859a647ec898';

/// See also [getPromotions].
@ProviderFor(getPromotions)
final getPromotionsProvider =
    AutoDisposeFutureProvider<List<PromotionModel>>.internal(
  getPromotions,
  name: r'getPromotionsProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getPromotionsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetPromotionsRef = AutoDisposeFutureProviderRef<List<PromotionModel>>;
String _$getPaymentStatusHash() => r'1be2c9d570b606f0687cebd67749908ab05c58d7';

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
class GetPaymentStatusFamily extends Family<AsyncValue<PaymentStatusModel>> {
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
    extends AutoDisposeFutureProvider<PaymentStatusModel> {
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
    FutureOr<PaymentStatusModel> Function(GetPaymentStatusRef provider) create,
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
  AutoDisposeFutureProviderElement<PaymentStatusModel> createElement() {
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
mixin GetPaymentStatusRef on AutoDisposeFutureProviderRef<PaymentStatusModel> {
  /// The parameter `referenceId` of this provider.
  String get referenceId;
}

class _GetPaymentStatusProviderElement
    extends AutoDisposeFutureProviderElement<PaymentStatusModel>
    with GetPaymentStatusRef {
  _GetPaymentStatusProviderElement(super.provider);

  @override
  String get referenceId => (origin as GetPaymentStatusProvider).referenceId;
}

String _$orderViewmodelHash() => r'8a31e850c71d2d802fd7f00e32f69685b451ee1c';

/// See also [OrderViewmodel].
@ProviderFor(OrderViewmodel)
final orderViewmodelProvider = AutoDisposeNotifierProvider<OrderViewmodel,
    OrderViewmodelStateModel>.internal(
  OrderViewmodel.new,
  name: r'orderViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderViewmodel = AutoDisposeNotifier<OrderViewmodelStateModel>;
String _$voucherCodeApplicationHash() =>
    r'ec3651a3d23d6cfc92eaa3e6bd4c70d16521b00b';

/// See also [VoucherCodeApplication].
@ProviderFor(VoucherCodeApplication)
final voucherCodeApplicationProvider =
    AutoDisposeAsyncNotifierProvider<VoucherCodeApplication, void>.internal(
  VoucherCodeApplication.new,
  name: r'voucherCodeApplicationProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$voucherCodeApplicationHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$VoucherCodeApplication = AutoDisposeAsyncNotifier<void>;
String _$offlinePaymentMethodCheckingViewmodelHash() =>
    r'61b1618eb079b90d9cb991b27ef38af4b5f268ed';

/// See also [OfflinePaymentMethodCheckingViewmodel].
@ProviderFor(OfflinePaymentMethodCheckingViewmodel)
final offlinePaymentMethodCheckingViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<OfflinePaymentMethodCheckingViewmodel,
        void>.internal(
  OfflinePaymentMethodCheckingViewmodel.new,
  name: r'offlinePaymentMethodCheckingViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$offlinePaymentMethodCheckingViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OfflinePaymentMethodCheckingViewmodel
    = AutoDisposeAsyncNotifier<void>;
String _$orderSubmissionHash() => r'64920ed56a2fe44ef41acddfa37d2e63b6dacad7';

/// See also [OrderSubmission].
@ProviderFor(OrderSubmission)
final orderSubmissionProvider =
    AutoDisposeAsyncNotifierProvider<OrderSubmission, void>.internal(
  OrderSubmission.new,
  name: r'orderSubmissionProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$orderSubmissionHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$OrderSubmission = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
