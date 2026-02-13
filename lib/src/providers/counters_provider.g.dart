// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'counters_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(countersStream)
const countersStreamProvider = CountersStreamProvider._();

final class CountersStreamProvider extends $FunctionalProvider<
        AsyncValue<LiveCounterList>, LiveCounterList, Stream<LiveCounterList>>
    with $FutureModifier<LiveCounterList>, $StreamProvider<LiveCounterList> {
  const CountersStreamProvider._()
      : super(
          from: null,
          argument: null,
          retry: null,
          name: r'countersStreamProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$countersStreamHash();

  @$internal
  @override
  $StreamProviderElement<LiveCounterList> $createElement(
          $ProviderPointer pointer) =>
      $StreamProviderElement(pointer);

  @override
  Stream<LiveCounterList> create(Ref ref) {
    return countersStream(ref);
  }
}

String _$countersStreamHash() => r'23fb9b1ca3769118a9bcda267986f7c042bdc419';
