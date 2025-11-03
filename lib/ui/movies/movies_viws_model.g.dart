// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movies_viws_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(MoviesViwsModel)
const moviesViwsModelProvider = MoviesViwsModelProvider._();

final class MoviesViwsModelProvider
    extends $NotifierProvider<MoviesViwsModel, MoviesViewEnum> {
  const MoviesViwsModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'moviesViwsModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$moviesViwsModelHash();

  @$internal
  @override
  MoviesViwsModel create() => MoviesViwsModel();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MoviesViewEnum value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MoviesViewEnum>(value),
    );
  }
}

String _$moviesViwsModelHash() => r'66f92337a3ef9f61e0fae10f4fe3f0cd0f01fd3e';

abstract class _$MoviesViwsModel extends $Notifier<MoviesViewEnum> {
  MoviesViewEnum build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<MoviesViewEnum, MoviesViewEnum>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<MoviesViewEnum, MoviesViewEnum>,
              MoviesViewEnum,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
