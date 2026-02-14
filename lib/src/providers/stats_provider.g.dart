// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'stats_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(chartData)
const chartDataProvider = ChartDataFamily._();

final class ChartDataProvider extends $FunctionalProvider<
        AsyncValue<List<double>>, List<double>, FutureOr<List<double>>>
    with $FutureModifier<List<double>>, $FutureProvider<List<double>> {
  const ChartDataProvider._(
      {required ChartDataFamily super.from,
      required (
        String,
        StatPeriod,
      )
          super.argument})
      : super(
          retry: null,
          name: r'chartDataProvider',
          isAutoDispose: true,
          dependencies: null,
          $allTransitiveDependencies: null,
        );

  @override
  String debugGetCreateSourceHash() => _$chartDataHash();

  @override
  String toString() {
    return r'chartDataProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  $FutureProviderElement<List<double>> $createElement(
          $ProviderPointer pointer) =>
      $FutureProviderElement(pointer);

  @override
  FutureOr<List<double>> create(Ref ref) {
    final argument = this.argument as (
      String,
      StatPeriod,
    );
    return chartData(
      ref,
      argument.$1,
      argument.$2,
    );
  }

  @override
  bool operator ==(Object other) {
    return other is ChartDataProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$chartDataHash() => r'1d14817147126cd1c441f03a6fc18209ca8cb8a0';

final class ChartDataFamily extends $Family
    with
        $FunctionalFamilyOverride<
            FutureOr<List<double>>,
            (
              String,
              StatPeriod,
            )> {
  const ChartDataFamily._()
      : super(
          retry: null,
          name: r'chartDataProvider',
          dependencies: null,
          $allTransitiveDependencies: null,
          isAutoDispose: true,
        );

  ChartDataProvider call(
    String counterId,
    StatPeriod period,
  ) =>
      ChartDataProvider._(argument: (
        counterId,
        period,
      ), from: this);

  @override
  String toString() => r'chartDataProvider';
}
