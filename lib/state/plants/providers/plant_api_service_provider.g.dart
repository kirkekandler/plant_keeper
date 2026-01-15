// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'plant_api_service_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(plantApiService)
const plantApiServiceProvider = PlantApiServiceProvider._();

final class PlantApiServiceProvider
    extends
        $FunctionalProvider<PlantApiService, PlantApiService, PlantApiService>
    with $Provider<PlantApiService> {
  const PlantApiServiceProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'plantApiServiceProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$plantApiServiceHash();

  @$internal
  @override
  $ProviderElement<PlantApiService> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  PlantApiService create(Ref ref) {
    return plantApiService(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(PlantApiService value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<PlantApiService>(value),
    );
  }
}

String _$plantApiServiceHash() => r'c97d29cb3adaa4823e6969f0fe0678042f76f241';
