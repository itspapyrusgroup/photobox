// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'printing_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getIsPrinterAvailableHash() =>
    r'c23c48b3c97c8d28959987c782ca43121db17faa';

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

/// See also [getIsPrinterAvailable].
@ProviderFor(getIsPrinterAvailable)
const getIsPrinterAvailableProvider = GetIsPrinterAvailableFamily();

/// See also [getIsPrinterAvailable].
class GetIsPrinterAvailableFamily extends Family<AsyncValue<bool>> {
  /// See also [getIsPrinterAvailable].
  const GetIsPrinterAvailableFamily();

  /// See also [getIsPrinterAvailable].
  GetIsPrinterAvailableProvider call(
    String printer,
  ) {
    return GetIsPrinterAvailableProvider(
      printer,
    );
  }

  @override
  GetIsPrinterAvailableProvider getProviderOverride(
    covariant GetIsPrinterAvailableProvider provider,
  ) {
    return call(
      provider.printer,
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
  String? get name => r'getIsPrinterAvailableProvider';
}

/// See also [getIsPrinterAvailable].
class GetIsPrinterAvailableProvider extends AutoDisposeFutureProvider<bool> {
  /// See also [getIsPrinterAvailable].
  GetIsPrinterAvailableProvider(
    String printer,
  ) : this._internal(
          (ref) => getIsPrinterAvailable(
            ref as GetIsPrinterAvailableRef,
            printer,
          ),
          from: getIsPrinterAvailableProvider,
          name: r'getIsPrinterAvailableProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getIsPrinterAvailableHash,
          dependencies: GetIsPrinterAvailableFamily._dependencies,
          allTransitiveDependencies:
              GetIsPrinterAvailableFamily._allTransitiveDependencies,
          printer: printer,
        );

  GetIsPrinterAvailableProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.printer,
  }) : super.internal();

  final String printer;

  @override
  Override overrideWith(
    FutureOr<bool> Function(GetIsPrinterAvailableRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetIsPrinterAvailableProvider._internal(
        (ref) => create(ref as GetIsPrinterAvailableRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        printer: printer,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<bool> createElement() {
    return _GetIsPrinterAvailableProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetIsPrinterAvailableProvider && other.printer == printer;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, printer.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetIsPrinterAvailableRef on AutoDisposeFutureProviderRef<bool> {
  /// The parameter `printer` of this provider.
  String get printer;
}

class _GetIsPrinterAvailableProviderElement
    extends AutoDisposeFutureProviderElement<bool>
    with GetIsPrinterAvailableRef {
  _GetIsPrinterAvailableProviderElement(super.provider);

  @override
  String get printer => (origin as GetIsPrinterAvailableProvider).printer;
}

String _$printingViewmodelHash() => r'aa5ad06d5158866dabaeef7593d443b12510e352';

/// See also [PrintingViewmodel].
@ProviderFor(PrintingViewmodel)
final printingViewmodelProvider =
    NotifierProvider<PrintingViewmodel, PrintingViewmodelStateModel>.internal(
  PrintingViewmodel.new,
  name: r'printingViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$printingViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PrintingViewmodel = Notifier<PrintingViewmodelStateModel>;
String _$photosPrintViewmodelHash() =>
    r'56b025ad81d0dcc0bdc75f4f6ecf5294cd5452b2';

/// See also [PhotosPrintViewmodel].
@ProviderFor(PhotosPrintViewmodel)
final photosPrintViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<PhotosPrintViewmodel, void>.internal(
  PhotosPrintViewmodel.new,
  name: r'photosPrintViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$photosPrintViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PhotosPrintViewmodel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
