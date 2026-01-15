// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'single_plant_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(singlePlant)
const singlePlantProvider = SinglePlantFamily._();

final class SinglePlantProvider
    extends $FunctionalProvider<Plant?, Plant?, Plant?>
    with $Provider<Plant?> {
  const SinglePlantProvider._({
    required SinglePlantFamily super.from,
    required String super.argument,
  }) : super(
         retry: null,
         name: r'singlePlantProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$singlePlantHash();

  @override
  String toString() {
    return r'singlePlantProvider'
        ''
        '($argument)';
  }

  @$internal
  @override
  $ProviderElement<Plant?> $createElement($ProviderPointer pointer) =>
      $ProviderElement(pointer);

  @override
  Plant? create(Ref ref) {
    final argument = this.argument as String;
    return singlePlant(ref, argument);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(Plant? value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<Plant?>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SinglePlantProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$singlePlantHash() => r'5ad8e2319e7ad903ae8c7529f08360b26667b9df';

final class SinglePlantFamily extends $Family
    with $FunctionalFamilyOverride<Plant?, String> {
  const SinglePlantFamily._()
    : super(
        retry: null,
        name: r'singlePlantProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SinglePlantProvider call(String plantId) =>
      SinglePlantProvider._(argument: plantId, from: this);

  @override
  String toString() => r'singlePlantProvider';
}
