// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'add_plant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(AddPlant)
const addPlantProvider = AddPlantProvider._();

final class AddPlantProvider extends $NotifierProvider<AddPlant, IsLoading> {
  const AddPlantProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'addPlantProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$addPlantHash();

  @$internal
  @override
  AddPlant create() => AddPlant();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$addPlantHash() => r'8349413a2cc9b8913e0dfaa5bad617653923cbfc';

abstract class _$AddPlant extends $Notifier<IsLoading> {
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
