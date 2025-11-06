// GENERATED CODE - DO NOT MODIFY BY HAND

part of 'remove_favorito_command.dart';

// **************************************************************************
// RiverpodGenerator
// **************************************************************************

// GENERATED CODE - DO NOT MODIFY BY HAND
// ignore_for_file: type=lint, type=warning

@ProviderFor(RemoveFavoritoCommand)
const removeFavoritoCommandProvider = RemoveFavoritoCommandFamily._();

final class RemoveFavoritoCommandProvider
    extends $NotifierProvider<RemoveFavoritoCommand, AsyncValue<int>> {
  const RemoveFavoritoCommandProvider._({
    required RemoveFavoritoCommandFamily super.from,
    required (Key, int) super.argument,
  }) : super(
         retry: null,
         name: r'removeFavoritoCommandProvider',
         isAutoDispose: true,
         dependencies: null,
         $allTransitiveDependencies: null,
       );

  @override
  String debugGetCreateSourceHash() => _$removeFavoritoCommandHash();

  @override
  String toString() {
    return r'removeFavoritoCommandProvider'
        ''
        '$argument';
  }

  @$internal
  @override
  RemoveFavoritoCommand create() => RemoveFavoritoCommand();

  /// {@macro riverpod.override_with_value}
  Override overrideWithValue(AsyncValue<int> value) {
    return $ProviderOverride(
      origin: this,
      providerOverride: $SyncValueProvider<AsyncValue<int>>(value),
    );
  }

  @override
  bool operator ==(Object other) {
    return other is RemoveFavoritoCommandProvider && other.argument == argument;
  }

  @override
  int get hashCode {
    return argument.hashCode;
  }
}

String _$removeFavoritoCommandHash() =>
    r'27258845c8e13fb9541fea99a819e63be86fa73e';

final class RemoveFavoritoCommandFamily extends $Family
    with
        $ClassFamilyOverride<
          RemoveFavoritoCommand,
          AsyncValue<int>,
          AsyncValue<int>,
          AsyncValue<int>,
          (Key, int)
        > {
  const RemoveFavoritoCommandFamily._()
    : super(
        retry: null,
        name: r'removeFavoritoCommandProvider',
        dependencies: null,
        $allTransitiveDependencies: null,
        isAutoDispose: true,
      );

  RemoveFavoritoCommandProvider call(Key key, int movieId) =>
      RemoveFavoritoCommandProvider._(argument: (key, movieId), from: this);

  @override
  String toString() => r'removeFavoritoCommandProvider';
}

abstract class _$RemoveFavoritoCommand extends $Notifier<AsyncValue<int>> {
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
