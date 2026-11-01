// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'photos_folder.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$photosFolderHash() => r'd402b28a36cc03835646adedb9daa3febfa3aaa3';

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

/// See also [photosFolder].
@ProviderFor(photosFolder)
const photosFolderProvider = PhotosFolderFamily();

/// See also [photosFolder].
class PhotosFolderFamily extends Family<String> {
  /// See also [photosFolder].
  const PhotosFolderFamily();

  /// See also [photosFolder].
  PhotosFolderProvider call(
    String transactionCode,
  ) {
    return PhotosFolderProvider(
      transactionCode,
    );
  }

  @override
  PhotosFolderProvider getProviderOverride(
    covariant PhotosFolderProvider provider,
  ) {
    return call(
      provider.transactionCode,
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
  String? get name => r'photosFolderProvider';
}

/// See also [photosFolder].
class PhotosFolderProvider extends AutoDisposeProvider<String> {
  /// See also [photosFolder].
  PhotosFolderProvider(
    String transactionCode,
  ) : this._internal(
          (ref) => photosFolder(
            ref as PhotosFolderRef,
            transactionCode,
          ),
          from: photosFolderProvider,
          name: r'photosFolderProvider',
          debugGetCreateSourceHash:
              const bool.fromEnvironment('dart.vm.product')
                  ? null
                  : _$photosFolderHash,
          dependencies: PhotosFolderFamily._dependencies,
          allTransitiveDependencies:
              PhotosFolderFamily._allTransitiveDependencies,
          transactionCode: transactionCode,
        );

  PhotosFolderProvider._internal(
    super._createNotifier, {
    required super.name,
    required super.dependencies,
    required super.allTransitiveDependencies,
    required super.debugGetCreateSourceHash,
    required super.from,
    required this.transactionCode,
  }) : super.internal();

  final String transactionCode;

  @override
  Override overrideWith(
    String Function(PhotosFolderRef provider) create,
  ) {
    return ProviderOverride(
      origin: this,
      override: PhotosFolderProvider._internal(
        (ref) => create(ref as PhotosFolderRef),
        from: from,
        name: null,
        dependencies: null,
        allTransitiveDependencies: null,
        debugGetCreateSourceHash: null,
        transactionCode: transactionCode,
      ),
    );
  }

  @override
  AutoDisposeProviderElement<String> createElement() {
    return _PhotosFolderProviderElement(this);
  }

  @override
  bool operator ==(Object other) {
    return other is PhotosFolderProvider &&
        other.transactionCode == transactionCode;
  }

  @override
  int get hashCode {
    var hash = _SystemHash.combine(0, runtimeType.hashCode);
    hash = _SystemHash.combine(hash, transactionCode.hashCode);

    return _SystemHash.finish(hash);
  }
}

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
mixin PhotosFolderRef on AutoDisposeProviderRef<String> {
  /// The parameter `transactionCode` of this provider.
  String get transactionCode;
}

class _PhotosFolderProviderElement extends AutoDisposeProviderElement<String>
    with PhotosFolderRef {
  _PhotosFolderProviderElement(super.provider);

  @override
  String get transactionCode =>
      (origin as PhotosFolderProvider).transactionCode;
}
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
