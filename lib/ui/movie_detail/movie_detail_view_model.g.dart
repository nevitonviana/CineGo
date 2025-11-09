// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'movie_detail_view_model.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(movieDetailCiewModel)
const movieDetailCiewModelProvider = MovieDetailCiewModelProvider._();

final class MovieDetailCiewModelProvider
    extends
        $FunctionalProvider<
          MovieDetailViewModel,
          MovieDetailViewModel,
          MovieDetailViewModel
        >
    with $Provider<MovieDetailViewModel> {
  const MovieDetailCiewModelProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'movieDetailCiewModelProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$movieDetailCiewModelHash();

  @$internal
  @override
  $ProviderElement<MovieDetailViewModel> $createElement(
    $ProviderPointer pointer,
  ) => $ProviderElement(pointer);

  @override
  MovieDetailViewModel create(Ref ref) {
    return movieDetailCiewModel(ref);
  }

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(MovieDetailViewModel value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<MovieDetailViewModel>(value),
    );
  }
}

String _$movieDetailCiewModelHash() =>
    r'97df6f8fc08f008658dfd008f611455655141894';
