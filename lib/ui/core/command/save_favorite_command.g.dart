// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'save_favorite_command.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(SaveFavoriteCommand)
const saveFavoriteCommandProvider = SaveFavoriteCommandFamily._();

final class SaveFavoriteCommandProvider
    extends $NotifierProvider<SaveFavoriteCommand, AsyncValue<int>> {
  const SaveFavoriteCommandProvider._({
    required SaveFavoriteCommandFamily super.from,
    required (Key, int) super.argument,
  }) : super(
         retry: null,
         name: r'saveFavoriteCommandProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$saveFavoriteCommandHash();

  @override
  String toString() {
    return r'saveFavoriteCommandProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  SaveFavoriteCommand create() => SaveFavoriteCommand();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<int>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is SaveFavoriteCommandProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$saveFavoriteCommandHash() =>
    r'05a51e1acc327e1899aecdd28d9db28977cc60f3';

final class SaveFavoriteCommandFamily extends $Family
    with
        $ClassFamilyOverride<
          SaveFavoriteCommand,
          AsyncValue<int>,
          AsyncValue<int>,
          AsyncValue<int>,
          (Key, int)
        > {
  const SaveFavoriteCommandFamily._()
    : super(
        retry: null,
        name: r'saveFavoriteCommandProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  SaveFavoriteCommandProvider call(Key key, int movieId) =>
      SaveFavoriteCommandProvider._(argument: (key, movieId), from: this);

  @override
  String toString() => r'saveFavoriteCommandProvider';
}

abstract class _$SaveFavoriteCommand extends $Notifier<AsyncValue<int>> {
  late final _$args = ref.$arg as (Key, int);
  Key get key => _$args.$1;
  int get movieId => _$args.$2;

  AsyncValue<int> build(Key key, int movieId);
  @$mustCallSuper
  @override
  void runBuild() {
    final created = build(_$args.$1, _$args.$2);
    final ref = this.ref as $Ref<AsyncValue<int>, AsyncValue<int>>;
    final element =
        ref.element
            as $ClassProviderElement<
              AnyNotifier<AsyncValue<int>, AsyncValue<int>>,
              AsyncValue<int>,
              Object?,
              Object?
            >;
    element.handleValue(ref, created);
  }
}
