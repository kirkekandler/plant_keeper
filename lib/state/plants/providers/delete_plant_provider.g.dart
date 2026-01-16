// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'delete_plant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(DeletePlant)
const deletePlantProvider = DeletePlantProvider._();

final class DeletePlantProvider
    extends $NotifierProvider<DeletePlant, IsLoading> {
  const DeletePlantProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'deletePlantProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$deletePlantHash();

  @$internal
  @override
  DeletePlant create() => DeletePlant();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(IsLoading value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<IsLoading>(value),
    );
  }
}

String _$deletePlantHash() => r'ef1aefcec78fd217497fdedc66d17b885b42dd9a';

abstract class _$DeletePlant extends $Notifier<IsLoading> {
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
