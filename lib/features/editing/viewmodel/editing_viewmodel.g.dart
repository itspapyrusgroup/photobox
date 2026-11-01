// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'editing_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getEditingPageSequenceHash() =>
    r'98ef0a8cd6d130251e87f9ba3ff7bfce64f65eb8';

/// Mobile platform will always have access to all pages.
/// Desktop platform will have access to pages based on service type.
///
/// Copied from [getEditingPageSequence].
@ProviderFor(getEditingPageSequence)
final getEditingPageSequenceProvider =
    AutoDisposeProvider<List<EditingPageModel>>.internal(
  getEditingPageSequence,
  name: r'getEditingPageSequenceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getEditingPageSequenceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetEditingPageSequenceRef
    = AutoDisposeProviderRef<List<EditingPageModel>>;
String _$getFilterCategoriesHash() =>
    r'27e4b2ec12789056735a78ff95eed53956ec1261';

/// See also [getFilterCategories].
@ProviderFor(getFilterCategories)
final getFilterCategoriesProvider =
    AutoDisposeFutureProvider<List<FilterCategoryModel>>.internal(
  getFilterCategories,
  name: r'getFilterCategoriesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getFilterCategoriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetFilterCategoriesRef
    = AutoDisposeFutureProviderRef<List<FilterCategoryModel>>;
String _$getFiltersHash() => r'e70b5222ff6863235479638b89841dcdf06d5e26';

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

/// See also [getFilters].
@ProviderFor(getFilters)
const getFiltersProvider = GetFiltersFamily();

/// See also [getFilters].
class GetFiltersFamily extends Family<AsyncValue<List<FilterModel>>> {
  /// See also [getFilters].
  const GetFiltersFamily();

  /// See also [getFilters].
  GetFiltersProvider call(
    int categoryId,
  ) {
    return GetFiltersProvider(
      categoryId,
    );
  }

  @override
  GetFiltersProvider getProviderOverride(
    covariant GetFiltersProvider provider,
  ) {
    return call(
      provider.categoryId,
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
  String? get name => r'getFiltersProvider';
}

/// See also [getFilters].
class GetFiltersProvider extends FutureProvider<List<FilterModel>> {
  /// See also [getFilters].
  GetFiltersProvider(
    int categoryId,
  ) : this._internal(
          (ref) => getFilters(
            ref as GetFiltersRef,
            categoryId,
          ),
          from: getFiltersProvider,
          name: r'getFiltersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getFiltersHash,
          dependencies: GetFiltersFamily._dependencies,
          allTransitiveDependencies:
              GetFiltersFamily._allTransitiveDependencies,
          categoryId: categoryId,
        );

  GetFiltersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int categoryId;

  @override
  Override overrideWith(
    FutureOr<List<FilterModel>> Function(GetFiltersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetFiltersProvider._internal(
        (ref) => create(ref as GetFiltersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  FutureProviderElement<List<FilterModel>> createElement() {
    return _GetFiltersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetFiltersProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetFiltersRef on FutureProviderRef<List<FilterModel>> {
  /// The parameter `categoryId` of this provider.
  int get categoryId;
}

class _GetFiltersProviderElement
    extends FutureProviderElement<List<FilterModel>> with GetFiltersRef {
  _GetFiltersProviderElement(super.provider);

  @override
  int get categoryId => (origin as GetFiltersProvider).categoryId;
}

String _$getDocumentHash() => r'dc160e0a4b16d43528226a5f6880d4a253328824';

/// See also [getDocument].
@ProviderFor(getDocument)
const getDocumentProvider = GetDocumentFamily();

/// See also [getDocument].
class GetDocumentFamily extends Family<AsyncValue<Uint8List?>> {
  /// See also [getDocument].
  const GetDocumentFamily();

  /// See also [getDocument].
  GetDocumentProvider call(
    String? objectPath,
  ) {
    return GetDocumentProvider(
      objectPath,
    );
  }

  @override
  GetDocumentProvider getProviderOverride(
    covariant GetDocumentProvider provider,
  ) {
    return call(
      provider.objectPath,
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
  String? get name => r'getDocumentProvider';
}

/// See also [getDocument].
class GetDocumentProvider extends FutureProvider<Uint8List?> {
  /// See also [getDocument].
  GetDocumentProvider(
    String? objectPath,
  ) : this._internal(
          (ref) => getDocument(
            ref as GetDocumentRef,
            objectPath,
          ),
          from: getDocumentProvider,
          name: r'getDocumentProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getDocumentHash,
          dependencies: GetDocumentFamily._dependencies,
          allTransitiveDependencies:
              GetDocumentFamily._allTransitiveDependencies,
          objectPath: objectPath,
        );

  GetDocumentProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.objectPath,
  }) : super.internal();

  final String? objectPath;

  @override
  Override overrideWith(
    FutureOr<Uint8List?> Function(GetDocumentRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetDocumentProvider._internal(
        (ref) => create(ref as GetDocumentRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        objectPath: objectPath,
      ),
    );
  }

  @override
  FutureProviderElement<Uint8List?> createElement() {
    return _GetDocumentProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetDocumentProvider && other.objectPath == objectPath;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, objectPath.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetDocumentRef on FutureProviderRef<Uint8List?> {
  /// The parameter `objectPath` of this provider.
  String? get objectPath;
}

class _GetDocumentProviderElement extends FutureProviderElement<Uint8List?>
    with GetDocumentRef {
  _GetDocumentProviderElement(super.provider);

  @override
  String? get objectPath => (origin as GetDocumentProvider).objectPath;
}

String _$getPhotosWithFilterAppliedHash() =>
    r'cb43c2d4457d145541e36f5034e2868a935b5ff1';

/// See also [getPhotosWithFilterApplied].
@ProviderFor(getPhotosWithFilterApplied)
const getPhotosWithFilterAppliedProvider = GetPhotosWithFilterAppliedFamily();

/// See also [getPhotosWithFilterApplied].
class GetPhotosWithFilterAppliedFamily
    extends Family<AsyncValue<List<Uint8List>>> {
  /// See also [getPhotosWithFilterApplied].
  const GetPhotosWithFilterAppliedFamily();

  /// See also [getPhotosWithFilterApplied].
  GetPhotosWithFilterAppliedProvider call({
    required Uint8List lutBytes,
    required List<Uint8List> imageBytesList,
  }) {
    return GetPhotosWithFilterAppliedProvider(
      lutBytes: lutBytes,
      imageBytesList: imageBytesList,
    );
  }

  @override
  GetPhotosWithFilterAppliedProvider getProviderOverride(
    covariant GetPhotosWithFilterAppliedProvider provider,
  ) {
    return call(
      lutBytes: provider.lutBytes,
      imageBytesList: provider.imageBytesList,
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
  String? get name => r'getPhotosWithFilterAppliedProvider';
}

/// See also [getPhotosWithFilterApplied].
class GetPhotosWithFilterAppliedProvider
    extends FutureProvider<List<Uint8List>> {
  /// See also [getPhotosWithFilterApplied].
  GetPhotosWithFilterAppliedProvider({
    required Uint8List lutBytes,
    required List<Uint8List> imageBytesList,
  }) : this._internal(
          (ref) => getPhotosWithFilterApplied(
            ref as GetPhotosWithFilterAppliedRef,
            lutBytes: lutBytes,
            imageBytesList: imageBytesList,
          ),
          from: getPhotosWithFilterAppliedProvider,
          name: r'getPhotosWithFilterAppliedProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getPhotosWithFilterAppliedHash,
          dependencies: GetPhotosWithFilterAppliedFamily._dependencies,
          allTransitiveDependencies:
              GetPhotosWithFilterAppliedFamily._allTransitiveDependencies,
          lutBytes: lutBytes,
          imageBytesList: imageBytesList,
        );

  GetPhotosWithFilterAppliedProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.lutBytes,
    required this.imageBytesList,
  }) : super.internal();

  final Uint8List lutBytes;
  final List<Uint8List> imageBytesList;

  @override
  Override overrideWith(
    FutureOr<List<Uint8List>> Function(GetPhotosWithFilterAppliedRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetPhotosWithFilterAppliedProvider._internal(
        (ref) => create(ref as GetPhotosWithFilterAppliedRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        lutBytes: lutBytes,
        imageBytesList: imageBytesList,
      ),
    );
  }

  @override
  FutureProviderElement<List<Uint8List>> createElement() {
    return _GetPhotosWithFilterAppliedProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetPhotosWithFilterAppliedProvider &&
        other.lutBytes == lutBytes &&
        other.imageBytesList == imageBytesList;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, lutBytes.hashCode);
    hash = _SystemHash.combine(hash, imageBytesList.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetPhotosWithFilterAppliedRef on FutureProviderRef<List<Uint8List>> {
  /// The parameter `lutBytes` of this provider.
  Uint8List get lutBytes;

  /// The parameter `imageBytesList` of this provider.
  List<Uint8List> get imageBytesList;
}

class _GetPhotosWithFilterAppliedProviderElement
    extends FutureProviderElement<List<Uint8List>>
    with GetPhotosWithFilterAppliedRef {
  _GetPhotosWithFilterAppliedProviderElement(super.provider);

  @override
  Uint8List get lutBytes =>
      (origin as GetPhotosWithFilterAppliedProvider).lutBytes;
  @override
  List<Uint8List> get imageBytesList =>
      (origin as GetPhotosWithFilterAppliedProvider).imageBytesList;
}

String _$getLayoutsHash() => r'e4ee82dc2914a12653d334d87063bba50bee037b';

/// See also [getLayouts].
@ProviderFor(getLayouts)
final getLayoutsProvider =
    AutoDisposeFutureProvider<List<LayoutModel>>.internal(
  getLayouts,
  name: r'getLayoutsProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getLayoutsHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetLayoutsRef = AutoDisposeFutureProviderRef<List<LayoutModel>>;
String _$getBackgroundCategoriesHash() =>
    r'f3133cf1dc7038e0961d6586ac39762ab6dea55a';

/// See also [getBackgroundCategories].
@ProviderFor(getBackgroundCategories)
const getBackgroundCategoriesProvider = GetBackgroundCategoriesFamily();

/// See also [getBackgroundCategories].
class GetBackgroundCategoriesFamily
    extends Family<AsyncValue<List<BackgroundCategoryModel>>> {
  /// See also [getBackgroundCategories].
  const GetBackgroundCategoriesFamily();

  /// See also [getBackgroundCategories].
  GetBackgroundCategoriesProvider call(
    int? layoutId,
  ) {
    return GetBackgroundCategoriesProvider(
      layoutId,
    );
  }

  @override
  GetBackgroundCategoriesProvider getProviderOverride(
    covariant GetBackgroundCategoriesProvider provider,
  ) {
    return call(
      provider.layoutId,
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
  String? get name => r'getBackgroundCategoriesProvider';
}

/// See also [getBackgroundCategories].
class GetBackgroundCategoriesProvider
    extends AutoDisposeFutureProvider<List<BackgroundCategoryModel>> {
  /// See also [getBackgroundCategories].
  GetBackgroundCategoriesProvider(
    int? layoutId,
  ) : this._internal(
          (ref) => getBackgroundCategories(
            ref as GetBackgroundCategoriesRef,
            layoutId,
          ),
          from: getBackgroundCategoriesProvider,
          name: r'getBackgroundCategoriesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getBackgroundCategoriesHash,
          dependencies: GetBackgroundCategoriesFamily._dependencies,
          allTransitiveDependencies:
              GetBackgroundCategoriesFamily._allTransitiveDependencies,
          layoutId: layoutId,
        );

  GetBackgroundCategoriesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.layoutId,
  }) : super.internal();

  final int? layoutId;

  @override
  Override overrideWith(
    FutureOr<List<BackgroundCategoryModel>> Function(
            GetBackgroundCategoriesRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetBackgroundCategoriesProvider._internal(
        (ref) => create(ref as GetBackgroundCategoriesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        layoutId: layoutId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<BackgroundCategoryModel>>
      createElement() {
    return _GetBackgroundCategoriesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetBackgroundCategoriesProvider &&
        other.layoutId == layoutId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, layoutId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetBackgroundCategoriesRef
    on AutoDisposeFutureProviderRef<List<BackgroundCategoryModel>> {
  /// The parameter `layoutId` of this provider.
  int? get layoutId;
}

class _GetBackgroundCategoriesProviderElement
    extends AutoDisposeFutureProviderElement<List<BackgroundCategoryModel>>
    with GetBackgroundCategoriesRef {
  _GetBackgroundCategoriesProviderElement(super.provider);

  @override
  int? get layoutId => (origin as GetBackgroundCategoriesProvider).layoutId;
}

String _$getLayoutBackgroundsHash() =>
    r'5f3e44e6cdc5540b8cbf72a6245a6f4e02d80faf';

/// See also [getLayoutBackgrounds].
@ProviderFor(getLayoutBackgrounds)
const getLayoutBackgroundsProvider = GetLayoutBackgroundsFamily();

/// See also [getLayoutBackgrounds].
class GetLayoutBackgroundsFamily
    extends Family<AsyncValue<List<LayoutBackgroundModel>>> {
  /// See also [getLayoutBackgrounds].
  const GetLayoutBackgroundsFamily();

  /// See also [getLayoutBackgrounds].
  GetLayoutBackgroundsProvider call(
    int layoutId,
    int? backgroundCategoryId,
  ) {
    return GetLayoutBackgroundsProvider(
      layoutId,
      backgroundCategoryId,
    );
  }

  @override
  GetLayoutBackgroundsProvider getProviderOverride(
    covariant GetLayoutBackgroundsProvider provider,
  ) {
    return call(
      provider.layoutId,
      provider.backgroundCategoryId,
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
  String? get name => r'getLayoutBackgroundsProvider';
}

/// See also [getLayoutBackgrounds].
class GetLayoutBackgroundsProvider
    extends AutoDisposeFutureProvider<List<LayoutBackgroundModel>> {
  /// See also [getLayoutBackgrounds].
  GetLayoutBackgroundsProvider(
    int layoutId,
    int? backgroundCategoryId,
  ) : this._internal(
          (ref) => getLayoutBackgrounds(
            ref as GetLayoutBackgroundsRef,
            layoutId,
            backgroundCategoryId,
          ),
          from: getLayoutBackgroundsProvider,
          name: r'getLayoutBackgroundsProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getLayoutBackgroundsHash,
          dependencies: GetLayoutBackgroundsFamily._dependencies,
          allTransitiveDependencies:
              GetLayoutBackgroundsFamily._allTransitiveDependencies,
          layoutId: layoutId,
          backgroundCategoryId: backgroundCategoryId,
        );

  GetLayoutBackgroundsProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.layoutId,
    required this.backgroundCategoryId,
  }) : super.internal();

  final int layoutId;
  final int? backgroundCategoryId;

  @override
  Override overrideWith(
    FutureOr<List<LayoutBackgroundModel>> Function(
            GetLayoutBackgroundsRef provider)
        create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetLayoutBackgroundsProvider._internal(
        (ref) => create(ref as GetLayoutBackgroundsRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        layoutId: layoutId,
        backgroundCategoryId: backgroundCategoryId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<LayoutBackgroundModel>>
      createElement() {
    return _GetLayoutBackgroundsProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetLayoutBackgroundsProvider &&
        other.layoutId == layoutId &&
        other.backgroundCategoryId == backgroundCategoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, layoutId.hashCode);
    hash = _SystemHash.combine(hash, backgroundCategoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetLayoutBackgroundsRef
    on AutoDisposeFutureProviderRef<List<LayoutBackgroundModel>> {
  /// The parameter `layoutId` of this provider.
  int get layoutId;

  /// The parameter `backgroundCategoryId` of this provider.
  int? get backgroundCategoryId;
}

class _GetLayoutBackgroundsProviderElement
    extends AutoDisposeFutureProviderElement<List<LayoutBackgroundModel>>
    with GetLayoutBackgroundsRef {
  _GetLayoutBackgroundsProviderElement(super.provider);

  @override
  int get layoutId => (origin as GetLayoutBackgroundsProvider).layoutId;
  @override
  int? get backgroundCategoryId =>
      (origin as GetLayoutBackgroundsProvider).backgroundCategoryId;
}

String _$getStickerCategoriesHash() =>
    r'2fc961312038518a4ed7c216bbb46d9e3db8ecc8';

/// See also [getStickerCategories].
@ProviderFor(getStickerCategories)
final getStickerCategoriesProvider =
    AutoDisposeFutureProvider<List<StickerCategoryModel>>.internal(
  getStickerCategories,
  name: r'getStickerCategoriesProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getStickerCategoriesHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetStickerCategoriesRef
    = AutoDisposeFutureProviderRef<List<StickerCategoryModel>>;
String _$getStickersHash() => r'2abc227c8223b7f71bce1a0cb6698be1136c56d5';

/// See also [getStickers].
@ProviderFor(getStickers)
const getStickersProvider = GetStickersFamily();

/// See also [getStickers].
class GetStickersFamily extends Family<AsyncValue<List<StickerModel>>> {
  /// See also [getStickers].
  const GetStickersFamily();

  /// See also [getStickers].
  GetStickersProvider call(
    int? categoryId,
  ) {
    return GetStickersProvider(
      categoryId,
    );
  }

  @override
  GetStickersProvider getProviderOverride(
    covariant GetStickersProvider provider,
  ) {
    return call(
      provider.categoryId,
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
  String? get name => r'getStickersProvider';
}

/// See also [getStickers].
class GetStickersProvider
    extends AutoDisposeFutureProvider<List<StickerModel>> {
  /// See also [getStickers].
  GetStickersProvider(
    int? categoryId,
  ) : this._internal(
          (ref) => getStickers(
            ref as GetStickersRef,
            categoryId,
          ),
          from: getStickersProvider,
          name: r'getStickersProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getStickersHash,
          dependencies: GetStickersFamily._dependencies,
          allTransitiveDependencies:
              GetStickersFamily._allTransitiveDependencies,
          categoryId: categoryId,
        );

  GetStickersProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.categoryId,
  }) : super.internal();

  final int? categoryId;

  @override
  Override overrideWith(
    FutureOr<List<StickerModel>> Function(GetStickersRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetStickersProvider._internal(
        (ref) => create(ref as GetStickersRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        categoryId: categoryId,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<StickerModel>> createElement() {
    return _GetStickersProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetStickersProvider && other.categoryId == categoryId;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, categoryId.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetStickersRef on AutoDisposeFutureProviderRef<List<StickerModel>> {
  /// The parameter `categoryId` of this provider.
  int? get categoryId;
}

class _GetStickersProviderElement
    extends AutoDisposeFutureProviderElement<List<StickerModel>>
    with GetStickersRef {
  _GetStickersProviderElement(super.provider);

  @override
  int? get categoryId => (origin as GetStickersProvider).categoryId;
}

String _$getGlobalKeyHash() => r'218e8612e232b695ac3969047c129979df5b23da';

/// See also [getGlobalKey].
@ProviderFor(getGlobalKey)
const getGlobalKeyProvider = GetGlobalKeyFamily();

/// See also [getGlobalKey].
class GetGlobalKeyFamily extends Family<GlobalKey> {
  /// See also [getGlobalKey].
  const GetGlobalKeyFamily();

  /// See also [getGlobalKey].
  GetGlobalKeyProvider call(
    String value,
  ) {
    return GetGlobalKeyProvider(
      value,
    );
  }

  @override
  GetGlobalKeyProvider getProviderOverride(
    covariant GetGlobalKeyProvider provider,
  ) {
    return call(
      provider.value,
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
  String? get name => r'getGlobalKeyProvider';
}

/// See also [getGlobalKey].
class GetGlobalKeyProvider extends Provider<GlobalKey> {
  /// See also [getGlobalKey].
  GetGlobalKeyProvider(
    String value,
  ) : this._internal(
          (ref) => getGlobalKey(
            ref as GetGlobalKeyRef,
            value,
          ),
          from: getGlobalKeyProvider,
          name: r'getGlobalKeyProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getGlobalKeyHash,
          dependencies: GetGlobalKeyFamily._dependencies,
          allTransitiveDependencies:
              GetGlobalKeyFamily._allTransitiveDependencies,
          value: value,
        );

  GetGlobalKeyProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.value,
  }) : super.internal();

  final String value;

  @override
  Override overrideWith(
    GlobalKey Function(GetGlobalKeyRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetGlobalKeyProvider._internal(
        (ref) => create(ref as GetGlobalKeyRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        value: value,
      ),
    );
  }

  @override
  ProviderElement<GlobalKey> createElement() {
    return _GetGlobalKeyProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetGlobalKeyProvider && other.value == value;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, value.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetGlobalKeyRef on ProviderRef<GlobalKey> {
  /// The parameter `value` of this provider.
  String get value;
}

class _GetGlobalKeyProviderElement extends ProviderElement<GlobalKey>
    with GetGlobalKeyRef {
  _GetGlobalKeyProviderElement(super.provider);

  @override
  String get value => (origin as GetGlobalKeyProvider).value;
}

String _$editingViewmodelHash() => r'7660464c19edd7cbe51f71bb55104412a6aadeb2';

/// See also [EditingViewmodel].
@ProviderFor(EditingViewmodel)
final editingViewmodelProvider =
    NotifierProvider<EditingViewmodel, EditingViewmodelStateModel>.internal(
  EditingViewmodel.new,
  name: r'editingViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$editingViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$EditingViewmodel = Notifier<EditingViewmodelStateModel>;
String _$photoSubmissionViewmodelHash() =>
    r'6776d6dfef9835acb3d9ccec2c5a61505a8f9ccc';

/// See also [PhotoSubmissionViewmodel].
@ProviderFor(PhotoSubmissionViewmodel)
final photoSubmissionViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<PhotoSubmissionViewmodel, void>.internal(
  PhotoSubmissionViewmodel.new,
  name: r'photoSubmissionViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$photoSubmissionViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PhotoSubmissionViewmodel = AutoDisposeAsyncNotifier<void>;
String _$photoDownloadViewmodelHash() =>
    r'3edcb9e2f705f9de9c9b47fb004262cba8ab115c';

/// See also [PhotoDownloadViewmodel].
@ProviderFor(PhotoDownloadViewmodel)
final photoDownloadViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<PhotoDownloadViewmodel, void>.internal(
  PhotoDownloadViewmodel.new,
  name: r'photoDownloadViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$photoDownloadViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PhotoDownloadViewmodel = AutoDisposeAsyncNotifier<void>;
String _$isCanvasListVisibleHash() =>
    r'a600cb84429f20652b363e7a2c33a2346af0e69b';

/// See also [IsCanvasListVisible].
@ProviderFor(IsCanvasListVisible)
final isCanvasListVisibleProvider =
    AutoDisposeNotifierProvider<IsCanvasListVisible, bool>.internal(
  IsCanvasListVisible.new,
  name: r'isCanvasListVisibleProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$isCanvasListVisibleHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$IsCanvasListVisible = AutoDisposeNotifier<bool>;
String _$canvasUploadAndSubmissionViewmodelHash() =>
    r'22a28e0a3be3f1d57e5d7c391a6631e40739c7d9';

/// See also [CanvasUploadAndSubmissionViewmodel].
@ProviderFor(CanvasUploadAndSubmissionViewmodel)
final canvasUploadAndSubmissionViewmodelProvider =
    AutoDisposeAsyncNotifierProvider<CanvasUploadAndSubmissionViewmodel,
        void>.internal(
  CanvasUploadAndSubmissionViewmodel.new,
  name: r'canvasUploadAndSubmissionViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$canvasUploadAndSubmissionViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$CanvasUploadAndSubmissionViewmodel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
