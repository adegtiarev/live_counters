// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'repository_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(counterRepository)
const counterRepositoryProvider = CounterRepositoryProvider._();

final class CounterRepositoryProvider extends $FunctionalProvider<
    CounterRepository,
    CounterRepository,
    CounterRepository> with $Provider<CounterRepository> {
  const CounterRepositoryProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'counterRepositoryProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$counterRepositoryHash();

  @$internal
  @override
  $ProviderElement<CounterRepository> $createElement(
          $ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  CounterRepository create(Ref ref) {
    return counterRepository(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(CounterRepository value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<CounterRepository>(value),
    );
  }
}

String _$counterRepositoryHash() => r'6a7cd66b93a2a94063f7ffb4521ae3f96e32cfa6';
