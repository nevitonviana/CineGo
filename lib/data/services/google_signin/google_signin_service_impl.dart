import 'dart:developer';

import 'package:cinebox/core/result.dart';
import 'package:google_sign_in/google_sign_in.dart';

import 'google_signin_service.dart';

class GoogleSigninServiceImpl implements GoogleSigninService {
  @override
  Future<Result<String>> isSignedIn() async {
    try {
      final logged = await GoogleSignIn.instance
          .attemptLightweightAuthentication();
      if (logged case GoogleSignInAccount(
        authentication: GoogleSignInAuthentication(
          idToken: final idToken?,
        ),
      )) {
        return Success(idToken);
      }
      return Failure(
        Exception('No user is currently signed in with Google'),
      );
    } catch (e, s) {
      log(
        'FNo user is currently signed in with Google',
        name: 'GoogleSignInService',
        error: e,
        stackTrace: s,
      );
      return Failure(
        Exception('No user is currently signed in with Google'),
      );
    }
  }

  @override
  Future<Result<String>> signIn() async {
    try {
      final auth = await GoogleSignIn.instance.authenticate(
        scopeHint: ['email', 'profile', 'openid'],
      );
      if (auth.authentication case GoogleSignInAuthentication(
        idToken: final idToken?,
      )) {
        return Success(idToken);
      }
      return Failure(
        Exception('Failed to retrieve idToken from Google Sign-In'),
      );
    } catch (e, s) {
      log(
        'Failed to retrieve idToken from Google Sign-In',
        name: 'GoogleSignInService',
        error: e,
        stackTrace: s,
      );
      return Failure(
        Exception('Failed to retrieve idToken from Google Sign-In'),
      );
    }
  }

  @override
  Future<Result<Unit>> signOut() async {
    try {
      await GoogleSignIn.instance.signOut();
      return successOfUnit();
    } catch (e, s) {
      log(
        'Google Sign-Out failed',
        name: 'GoogleSignInService',
        error: e,
        stackTrace: s,
      );
      return Failure(
        Exception('Google Sign-Out failed'),
      );
    }
  }
}
