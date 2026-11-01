// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photos_capture_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getImageListHash() => r'315be99785820190c7e35b3fe29454b385da7c74';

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

/// See also [getImageList].
@ProviderFor(getImageList)
const getImageListProvider = GetImageListFamily();

/// See also [getImageList].
class GetImageListFamily extends Family<AsyncValue<List<String>>> {
  /// See also [getImageList].
  const GetImageListFamily();

  /// See also [getImageList].
  GetImageListProvider call(
    String folderPath,
  ) {
    return GetImageListProvider(
      folderPath,
    );
  }

  @override
  GetImageListProvider getProviderOverride(
    covariant GetImageListProvider provider,
  ) {
    return call(
      provider.folderPath,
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
  String? get name => r'getImageListProvider';
}

/// See also [getImageList].
class GetImageListProvider extends AutoDisposeFutureProvider<List<String>> {
  /// See also [getImageList].
  GetImageListProvider(
    String folderPath,
  ) : this._internal(
          (ref) => getImageList(
            ref as GetImageListRef,
            folderPath,
          ),
          from: getImageListProvider,
          name: r'getImageListProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getImageListHash,
          dependencies: GetImageListFamily._dependencies,
          allTransitiveDependencies:
              GetImageListFamily._allTransitiveDependencies,
          folderPath: folderPath,
        );

  GetImageListProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.folderPath,
  }) : super.internal();

  final String folderPath;

  @override
  Override overrideWith(
    FutureOr<List<String>> Function(GetImageListRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetImageListProvider._internal(
        (ref) => create(ref as GetImageListRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        folderPath: folderPath,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<List<String>> createElement() {
    return _GetImageListProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetImageListProvider && other.folderPath == folderPath;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, folderPath.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetImageListRef on AutoDisposeFutureProviderRef<List<String>> {
  /// The parameter `folderPath` of this provider.
  String get folderPath;
}

class _GetImageListProviderElement
    extends AutoDisposeFutureProviderElement<List<String>>
    with GetImageListRef {
  _GetImageListProviderElement(super.provider);

  @override
  String get folderPath => (origin as GetImageListProvider).folderPath;
}

String _$getPhotoBytesHash() => r'a22cb459a2f6d74c7e0c28b4c4af4b34361b3d5d';

/// See also [getPhotoBytes].
@ProviderFor(getPhotoBytes)
const getPhotoBytesProvider = GetPhotoBytesFamily();

/// See also [getPhotoBytes].
class GetPhotoBytesFamily extends Family<AsyncValue<PhotoFileModel?>> {
  /// See also [getPhotoBytes].
  const GetPhotoBytesFamily();

  /// See also [getPhotoBytes].
  GetPhotoBytesProvider call(
    String? filePath,
  ) {
    return GetPhotoBytesProvider(
      filePath,
    );
  }

  @override
  GetPhotoBytesProvider getProviderOverride(
    covariant GetPhotoBytesProvider provider,
  ) {
    return call(
      provider.filePath,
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
  String? get name => r'getPhotoBytesProvider';
}

/// See also [getPhotoBytes].
class GetPhotoBytesProvider extends AutoDisposeFutureProvider<PhotoFileModel?> {
  /// See also [getPhotoBytes].
  GetPhotoBytesProvider(
    String? filePath,
  ) : this._internal(
          (ref) => getPhotoBytes(
            ref as GetPhotoBytesRef,
            filePath,
          ),
          from: getPhotoBytesProvider,
          name: r'getPhotoBytesProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$getPhotoBytesHash,
          dependencies: GetPhotoBytesFamily._dependencies,
          allTransitiveDependencies:
              GetPhotoBytesFamily._allTransitiveDependencies,
          filePath: filePath,
        );

  GetPhotoBytesProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.filePath,
  }) : super.internal();

  final String? filePath;

  @override
  Override overrideWith(
    FutureOr<PhotoFileModel?> Function(GetPhotoBytesRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: GetPhotoBytesProvider._internal(
        (ref) => create(ref as GetPhotoBytesRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        filePath: filePath,
      ),
    );
  }

  @override
  AutoDisposeFutureProviderElement<PhotoFileModel?> createElement() {
    return _GetPhotoBytesProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is GetPhotoBytesProvider && other.filePath == filePath;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, filePath.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin GetPhotoBytesRef on AutoDisposeFutureProviderRef<PhotoFileModel?> {
  /// The parameter `filePath` of this provider.
  String? get filePath;
}

class _GetPhotoBytesProviderElement
    extends AutoDisposeFutureProviderElement<PhotoFileModel?>
    with GetPhotoBytesRef {
  _GetPhotoBytesProviderElement(super.provider);

  @override
  String? get filePath => (origin as GetPhotoBytesProvider).filePath;
}

String _$getDedicatedCameraStatusHash() =>
    r'b9c767d73679169af814263c2850367f3e6ecf85';

/// See also [getDedicatedCameraStatus].
@ProviderFor(getDedicatedCameraStatus)
final getDedicatedCameraStatusProvider =
    AutoDisposeStreamProvider<bool>.internal(
  getDedicatedCameraStatus,
  name: r'getDedicatedCameraStatusProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$getDedicatedCameraStatusHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetDedicatedCameraStatusRef = AutoDisposeStreamProviderRef<bool>;
String _$photosCaptureViewmodelHash() =>
    r'1ef7ab8247ea756929d562910e315404a8ed2df0';

/// See also [PhotosCaptureViewmodel].
@ProviderFor(PhotosCaptureViewmodel)
final photosCaptureViewmodelProvider = AutoDisposeNotifierProvider<
    PhotosCaptureViewmodel, PhotosCaptureViewmodelStateModel>.internal(
  PhotosCaptureViewmodel.new,
  name: r'photosCaptureViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$photosCaptureViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$PhotosCaptureViewmodel
    = AutoDisposeNotifier<PhotosCaptureViewmodelStateModel>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
