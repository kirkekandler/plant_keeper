// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'water_plant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(WaterPlant)
const waterPlantProvider = WaterPlantProvider._();

final class WaterPlantProvider
    extends $NotifierProvider<WaterPlant, IsLoading> {
  const WaterPlantProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'waterPlantProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$waterPlantHash();

  @$internal
  @override
  WaterPlant create() => WaterPlant();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$waterPlantHash() => r'ff8b85ac8605095ab37f4b287d92d8465837f3ae';

abstract class _$WaterPlant extends $Notifier<IsLoading> {
  IsLoading build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<IsLoading, IsLoading>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<IsLoading, IsLoading>,
              IsLoading,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
