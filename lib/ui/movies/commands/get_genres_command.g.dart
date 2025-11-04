// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'get_genres_command.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(GetGenresCommand)
const getGenresCommandProvider = GetGenresCommandProvider._();

final class GetGenresCommandProvider
    extends $AsyncNotifierProvider<GetGenresCommand, List<Genre>> {
  const GetGenresCommandProvider._()
    : super(
        from: null,
        argument: null,
        retry: null,
        name: r'getGenresCommandProvider',
        isAutoDispose: true,
        dependencies: null,
        $allTransitiveDependencies: null,
      );

  @override
  String debugGetCreateSourceHash() => _$getGenresCommandHash();

  @$internal
  @override
  GetGenresCommand create() => GetGenresCommand();
}

String _$getGenresCommandHash() => r'775e40c29a3626b098c794809e7521868a8010cd';

abstract class _$GetGenresCommand extends $AsyncNotifier<List<Genre>> {
  FutureOr<List<Genre>> build();
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build();
    final ref = this.ref as $Ref<AsyncValue<List<Genre>>, List<Genre>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<List<Genre>>, List<Genre>>,
              AsyncValue<List<Genre>>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
