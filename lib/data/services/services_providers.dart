import 'package:flutter_secure_storage/flutter_secure_storage.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../../domain/usecases/get_movies_by_name_usecasa.dart';
import '../repositories/repositores_providers.dart';
import '../../core/rest_client/backend_rest_client_provider.dart';
import '../../core/rest_client/tmdb_rest_client_provider.dart';
import 'auth/auth_service.dart';
import 'google_signin/google_signin_service.dart';
import 'google_signin/google_signin_service_impl.dart';
import 'local_storage/local_storage.service.dart';
import 'local_storage/local_storage_service_impl.dart';
import 'movies/movies_service.dart';
import 'tmdb/tmdb_service.dart';

part 'services_providers.g.dart';

@riverpod
GoogleSigninService googleSigninService(Ref ref) {
  return GoogleSigninServiceImpl();
}

@Riverpod(keepAlive: true)
LocalStorageService localStorageService(Ref ref) {
  return LocalStorageServiceImpl(flutterSecureStorage: FlutterSecureStorage());
}

@Riverpod()
AuthService authService(Ref ref) {
  return AuthService(ref.read(backenRestClientProvider));
}

@Riverpod()
TmdbService tmdbService(Ref ref) {
  return TmdbService(ref.read(tmdbRestClientProvider));
}

@Riverpod()
GetMoviesByNameUsecasa getMoviesByNameUsecasa(Ref ref) =>
    GetMoviesByNameUsecasa(
      tmdbRepository: ref.read(tmdbRepositoryProvider),
      moviesRepository: ref.read(moviesRepositoryProvider),
    );

@Riverpod()
MoviesService moviesService(Ref ref) =>
    MoviesService(ref.read(backenRestClientProvider));
