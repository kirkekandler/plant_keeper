// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'edit_plant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(EditPlant)
const editPlantProvider = EditPlantProvider._();

final class EditPlantProvider extends $NotifierProvider<EditPlant, IsLoading> {
  const EditPlantProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'editPlantProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$editPlantHash();

  @$internal
  @override
  EditPlant create() => EditPlant();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$editPlantHash() => r'36dcb8dbf090380c530176e4e5592b71b2316327';

abstract class _$EditPlant extends $Notifier<IsLoading> {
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
