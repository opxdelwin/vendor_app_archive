import 'package:firebase_auth/firebase_auth.dart';
import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/app_state.dart';
import 'package:mysanji_vendor_app/backend/backend.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';

import 'base_auth_user_provider.dart';

abstract class AuthManager {
  Future signOut();
  Future deleteUser(BuildContext context);
  Future updateEmail({required String email, required BuildContext context});
  Future resetPassword({required String email, required BuildContext context});
  Future sendEmailVerification() async => currentUser?.sendEmailVerification();
  Future refreshUser() async => currentUser?.refreshUser();
}

mixin EmailSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithEmail(
    BuildContext context,
    String email,
    String password,
  );

  Future<BaseAuthUser?> createAccountWithEmail(
    BuildContext context,
    String email,
    String password,
  );
}

mixin AnonymousSignInManager on AuthManager {
  Future<BaseAuthUser?> signInAnonymously(BuildContext context);
}

mixin AppleSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithApple(BuildContext context);
}

mixin GoogleSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithGoogle(BuildContext context);
}

mixin JwtSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithJwtToken(
    BuildContext context,
    String jwtToken,
  );
}

mixin PhoneSignInManager on AuthManager {
  Future beginPhoneAuth({
    required BuildContext context,
    required String phoneNumber,
    required void Function(BuildContext) onCodeSent,
  });

  Future verifySmsCode({
    required BuildContext context,
    required String smsCode,
  });
}

mixin FacebookSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithFacebook(BuildContext context);
}

mixin MicrosoftSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithMicrosoft(
    BuildContext context,
    List<String> scopes,
    String tenantId,
  );
}

mixin GithubSignInManager on AuthManager {
  Future<BaseAuthUser?> signInWithGithub(BuildContext context);
}

/// Verifies if the currently signed-in user is a registered vendor.
///
/// This function performs the following checks:
/// 1. Verifies if there is a currently signed-in Firebase user
/// 2. Queries Firestore to check if the user is registered as a vendor
/// 3. If verified, sets the branch reference in FFAppState
///
/// Returns:
/// * `true` if the user is verified as a vendor
/// * `false` if:
///   - No user is signed in
///   - User is not registered as a vendor (also triggers sign out)
///
/// Throws:
/// * May throw Firebase exceptions during auth or Firestore operations
Future<bool> verifyVendor() async {
  Logger.i("Starting Vendor Verification");
  if (FirebaseAuth.instance.currentUser == null) {
    Logger.i("No User Signed In, Quitting Vendor Verification");
    return false;
  }

  final docResult = await FirebaseFirestore.instance
      .collectionGroup('vendors')
      .where('uid', isEqualTo: FirebaseAuth.instance.currentUser!.uid)
      .limit(1)
      .get();

  if (docResult.docs.isEmpty) {
    Logger.w("Current User is not a vendor");
    await FirebaseAuth.instance.signOut();
    return false;
  }
  final branchCode = docResult.docs.first.data()['branch_code'] as String;
  FFAppState().branchRef = FirebaseFirestore.instance.doc('root/$branchCode');
  Logger.i("Current User is vendor of $branchCode");
  return true;
}
