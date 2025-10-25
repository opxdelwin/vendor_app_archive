import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:google_sign_in/google_sign_in.dart';
import 'package:mysanji_vendor_app/shared/auth/api_auth/index.dart';
import 'package:mysanji_vendor_app/shared/auth/auth_manager.dart';
import 'package:mysanji_vendor_app/shared/auth/base_auth_user_provider.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import 'package:sign_in_with_apple/sign_in_with_apple.dart';
import 'firebase_user_provider.dart';

export '../base_auth_user_provider.dart';

class FirebaseAuthManager extends AuthManager
    with
        EmailSignInManager,
        GoogleSignInManager,
        AppleSignInManager,
        AnonymousSignInManager,
        PhoneSignInManager {
  final FirebaseAuth _firebaseAuth = FirebaseAuth.instance;
  final GoogleSignIn _googleSignIn = GoogleSignIn();

  @override
  Future signOut() async {
    try {
      await _firebaseAuth.signOut();
      await _googleSignIn.signOut();
      await clearFirebaseAuthState();
      Logger.i('User signed out successfully');
    } catch (e) {
      Logger.e('Error during sign out: $e');
      await clearFirebaseAuthState();
    }
  }

  @override
  Future deleteUser(BuildContext context, String uid) async {
    throw UnimplementedError();
  }

  @override
  Future updateEmail({
    required String email,
    required BuildContext context,
  }) async {
    throw UnimplementedError();
    // try {
    //   final user = _firebaseAuth.currentUser;
    //   if (user == null) {
    //     throw Exception('No user logged in');
    //   }

    //   await user.updateEmail(email);
    //   Logger.i('Email updated successfully');

    //   if (context.mounted) {
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       const SnackBar(content: Text('Email updated successfully')),
    //     );
    //   }
    // } catch (e) {
    //   Logger.e('Error updating email: $e');
    //   if (context.mounted) {
    //     ScaffoldMessenger.of(context).hideCurrentSnackBar();
    //     ScaffoldMessenger.of(context).showSnackBar(
    //       SnackBar(content: Text('Error updating email: ${e.toString()}')),
    //     );
    //   }
    // }
  }

  @override
  Future resetPassword({
    required String email,
    required BuildContext context,
  }) async {
    throw UnimplementedError();
  }

  @override
  Future sendEmailVerification() async {
    throw UnimplementedError();
  }

  @override
  Future refreshUser() async {
    try {
      final user = _firebaseAuth.currentUser;
      if (user == null) {
        return;
      }

      await user.reload();
      final updatedUser = _firebaseAuth.currentUser;
      if (updatedUser != null) {
        final firebaseUser =
            MysanjiBranchManagerFirebaseUser.fromUser(updatedUser);
        if (firebaseUser != null) {
          emitFirebaseAuthStateChange(firebaseUser);
        }
        Logger.i('User refreshed successfully');
      }
    } catch (e) {
      Logger.e('Error refreshing user: $e');
    }
  }

  @override
  Future<BaseAuthUser?> signInWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    return _signInOrCreateAccount(
      context,
      () => _firebaseAuth.signInWithEmailAndPassword(
        email: email,
        password: password,
      ),
      'EMAIL_SIGNIN',
    );
  }

  @override
  Future<BaseAuthUser?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password,
  ) async {
    return _signInOrCreateAccount(
      context,
      () => _firebaseAuth.createUserWithEmailAndPassword(
        email: email,
        password: password,
      ),
      'EMAIL_SIGNUP',
    );
  }

  @override
  Future<BaseAuthUser?> signInWithGoogle(BuildContext context) async {
    return _signInOrCreateAccount(
      context,
      () => _signInWithGoogle(),
      'GOOGLE_SIGNIN',
    );
  }

  @override
  Future<BaseAuthUser?> signInWithApple(BuildContext context) async {
    return _signInOrCreateAccount(
      context,
      () => _signInWithApple(),
      'APPLE_SIGNIN',
    );
  }

  @override
  Future<BaseAuthUser?> signInAnonymously(BuildContext context) async {
    throw UnimplementedError();
  }

  String? _phoneVerificationId;

  @override
  Future beginPhoneAuth({
    required BuildContext context,
    required String phoneNumber,
    required void Function(BuildContext) onCodeSent,
  }) async {
    try {
      await _firebaseAuth.verifyPhoneNumber(
        phoneNumber: phoneNumber,
        verificationCompleted: (PhoneAuthCredential credential) async {
          // Auto-retrieval or instant verification
          final userCredential =
              await _firebaseAuth.signInWithCredential(credential);
          final user = MysanjiBranchManagerFirebaseUser.fromUserCredential(
            userCredential,
          );
          emitAuthStateChange(user);
          Logger.i('Phone authentication completed automatically');
        },
        verificationFailed: (FirebaseAuthException e) {
          Logger.e('Phone verification failed: $e');
          if (context.mounted) {
            ScaffoldMessenger.of(context).hideCurrentSnackBar();
            ScaffoldMessenger.of(context).showSnackBar(
              SnackBar(
                content: Text('Phone verification failed: ${e.message}'),
              ),
            );
          }
        },
        codeSent: (String verificationId, int? resendToken) {
          _phoneVerificationId = verificationId;
          Logger.i('SMS code sent to $phoneNumber');
          onCodeSent(context);
        },
        codeAutoRetrievalTimeout: (String verificationId) {
          _phoneVerificationId = verificationId;
          Logger.i('Code auto-retrieval timeout');
        },
      );
      return true;
    } catch (e) {
      Logger.e('Error starting phone auth: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
      return false;
    }
  }

  @override
  Future<BaseAuthUser?> verifySmsCode({
    required BuildContext context,
    required String smsCode,
  }) async {
    try {
      if (_phoneVerificationId == null) {
        throw Exception('Phone verification not initiated');
      }

      final credential = PhoneAuthProvider.credential(
        verificationId: _phoneVerificationId!,
        smsCode: smsCode,
      );

      final userCredential = await _firebaseAuth.signInWithCredential(
        credential,
      );
      final user = MysanjiBranchManagerFirebaseUser.fromUserCredential(
        userCredential,
      );
      emitAuthStateChange(user);
      Logger.i('Phone authentication successful');
      return user;
    } catch (e) {
      Logger.e('Error verifying SMS code: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error verifying code: ${e.toString()}')),
        );
      }
      return null;
    }
  }

  // Private helper methods

  Future<UserCredential> _signInWithGoogle() async {
    final GoogleSignInAccount? googleUser = await _googleSignIn.signIn();
    if (googleUser == null) {
      throw Exception('Google sign-in was cancelled');
    }

    final GoogleSignInAuthentication googleAuth =
        await googleUser.authentication;
    final credential = GoogleAuthProvider.credential(
      accessToken: googleAuth.accessToken,
      idToken: googleAuth.idToken,
    );

    return await _firebaseAuth.signInWithCredential(credential);
  }

  Future<UserCredential> _signInWithApple() async {
    final appleCredential = await SignInWithApple.getAppleIDCredential(
      scopes: [
        AppleIDAuthorizationScopes.email,
        AppleIDAuthorizationScopes.fullName,
      ],
    );

    final oauthCredential = OAuthProvider("apple.com").credential(
      idToken: appleCredential.identityToken,
      accessToken: appleCredential.authorizationCode,
    );

    return await _firebaseAuth.signInWithCredential(oauthCredential);
  }

  Future<BaseAuthUser?> _signInOrCreateAccount(
    BuildContext context,
    Future<UserCredential> Function() authFunc,
    String authProvider,
  ) async {
    try {
      final userCredential = await authFunc();
      final user =
          MysanjiBranchManagerFirebaseUser.fromUserCredential(userCredential);
      emitAuthStateChange(user);
      Logger.i('$authProvider authentication successful');
      return user;
    } catch (e) {
      Logger.e('Error during $authProvider: $e');

      String errorMsg = 'Authentication failed';
      if (e is FirebaseAuthException) {
        switch (e.code) {
          case 'email-already-in-use':
            errorMsg =
                'Error: The email is already in use by a different account';
            break;
          case 'invalid-credential':
          case 'wrong-password':
          case 'user-not-found':
            errorMsg =
                'Error: The supplied credentials are incorrect or invalid';
            break;
          case 'weak-password':
            errorMsg = 'Error: The password is too weak';
            break;
          case 'invalid-email':
            errorMsg = 'Error: The email address is invalid';
            break;
          case 'operation-not-allowed':
            errorMsg = 'Error: This sign-in method is not enabled';
            break;
          case 'user-disabled':
            errorMsg = 'Error: This account has been disabled';
            break;
          default:
            errorMsg = 'Error: ${e.message}';
        }
      } else {
        errorMsg = 'Error: ${e.toString()}';
      }

      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text(errorMsg)),
        );
      }
      return null;
    }
  }
}
