// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'user_plants_provider.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(userPlants)
const userPlantsProvider = UserPlantsProvider._();

final class UserPlantsProvider
    extends
        $FunctionalProvider<
          AsyncValue<Iterable<Plant>>,
          Iterable<Plant>,
          Stream<Iterable<Plant>>
        >
    with $FutureModifier<Iterable<Plant>>, $StreamProvider<Iterable<Plant>> {
  const UserPlantsProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'userPlantsProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$userPlantsHash();

  @$internal
  @override
  $StreamProviderElement<Iterable<Plant>> $createElement(
    $ProviderPointer pointer,
  ) => $StreamProviderElement(pointer);

  @override
  Stream<Iterable<Plant>> create(Ref ref) {
    return userPlants(ref);
  }
}

String _$userPlantsHash() => r'28e742a9c26d5b63693dcd1992f9950f31ef73ae';
