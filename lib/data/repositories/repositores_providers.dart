import 'package:cinebox/data/repositories/auth/auth_repository.dart';
import 'package:riverpod_annotation/riverpod_annotation.dart';

import '../services/services_providers.dart';
import 'auth/auth_repository_impl.dart';

part 'repositores_providers.g.dart';

@riverpod
AuthRepository authRepository(Ref ref) {
  return AuthRepositoryImpl(
    localStorageService: ref.read(localStorageServiceProvider),
    googleSigninService: ref.read(googleSigninServiceProvider),

    authService: ref.read(authServiceProvider),
  );
}
