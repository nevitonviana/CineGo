// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_movie_datails_command.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GetMovieDatailsCommand)
const getMovieDatailsCommandProvider = GetMovieDatailsCommandProvider._();

final class GetMovieDatailsCommandProvider
    extends
        $NotifierProvider<GetMovieDatailsCommand, AsyncValue<MovieDetail?>> {
  const GetMovieDatailsCommandProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getMovieDatailsCommandProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getMovieDatailsCommandHash();

  @$internal
  @override
  GetMovieDatailsCommand create() => GetMovieDatailsCommand();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<MovieDetail?> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<MovieDetail?>>(value),
    );
  }
}

String _$getMovieDatailsCommandHash() =>
    r'a723b4a5c2115b6417c066b932d2747794bfce2f';

abstract class _$GetMovieDatailsCommand
    extends $Notifier<AsyncValue<MovieDetail?>> {
  AsyncValue<MovieDetail?> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref =
        this.ref as $Ref<AsyncValue<MovieDetail?>, AsyncValue<MovieDetail?>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<MovieDetail?>, AsyncValue<MovieDetail?>>,
              AsyncValue<MovieDetail?>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
