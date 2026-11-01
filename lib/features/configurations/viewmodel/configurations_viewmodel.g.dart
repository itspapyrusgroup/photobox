// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'configurations_viewmodel.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$getPrintersHash() => r'7d6adcf4421c70057915c82eae818e0e722182a2';

/// See also [getPrinters].
@ProviderFor(getPrinters)
final getPrintersProvider = AutoDisposeFutureProvider<List<String>>.internal(
  getPrinters,
  name: r'getPrintersProvider',
  debugGetCreateSourceHash:
      const bool.fromEnvironment('dart.vm.product') ? null : _$getPrintersHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef GetPrintersRef = AutoDisposeFutureProviderRef<List<String>>;
String _$configurationsViewmodelHash() =>
    r'bfbd642fef74de53e5b54af45a4e3dad9a096963';

/// See also [ConfigurationsViewmodel].
@ProviderFor(ConfigurationsViewmodel)
final configurationsViewmodelProvider = NotifierProvider<
    ConfigurationsViewmodel, ConfigurationsViewmodelStateModel>.internal(
  ConfigurationsViewmodel.new,
  name: r'configurationsViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$configurationsViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$ConfigurationsViewmodel = Notifier<ConfigurationsViewmodelStateModel>;
String _$environmentSubmissionViewmodelHash() =>
    r'e1dff46ed5ed6d3a6b3560ae7f63d29bbde6a97b';

/// See also [EnvironmentSubmissionViewmodel].
@ProviderFor(EnvironmentSubmissionViewmodel)
final environmentSubmissionViewmodelProvider = AutoDisposeAsyncNotifierProvider<
    EnvironmentSubmissionViewmodel, void>.internal(
  EnvironmentSubmissionViewmodel.new,
  name: r'environmentSubmissionViewmodelProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$environmentSubmissionViewmodelHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

typedef _$EnvironmentSubmissionViewmodel = AutoDisposeAsyncNotifier<void>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
