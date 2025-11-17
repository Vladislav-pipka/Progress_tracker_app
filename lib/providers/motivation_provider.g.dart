// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'motivation_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

String _$motivationServiceHash() => r'04a4ee9dac24dfac95a35a8ece256dfc091922fe';

/// See also [motivationService].
@ProviderFor(motivationService)
final motivationServiceProvider =
    AutoDisposeProvider<MotivationService>.internal(
  motivationService,
  name: r'motivationServiceProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$motivationServiceHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MotivationServiceRef = AutoDisposeProviderRef<MotivationService>;
String _$motivationalQuoteHash() => r'91ab621e5a79b8001ab542e68f463c41090a7608';

/// See also [motivationalQuote].
@ProviderFor(motivationalQuote)
final motivationalQuoteProvider = AutoDisposeFutureProvider<Quote>.internal(
  motivationalQuote,
  name: r'motivationalQuoteProvider',
  debugGetCreateSourceHash: const bool.fromEnvironment('dart.vm.product')
      ? null
      : _$motivationalQuoteHash,
  dependencies: null,
  allTransitiveDependencies: null,
);

@Deprecated('Will be removed in 3.0. Use Ref instead')
// ignore: unused_element
typedef MotivationalQuoteRef = AutoDisposeFutureProviderRef<Quote>;
// ignore_for_file: type=lint
// ignore_for_file: subtype_of_sealed_class, invalid_use_of_internal_member, invalid_use_of_visible_for_testing_member, deprecated_member_use_from_same_package
