import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import 'package:mysanji_vendor_app/shared/repositories/branch/repo.dart';
import 'package:mysanji_vendor_app/shared/repositories/vendor/repo.dart';
import 'base_auth_user_provider.dart';
import 'api_auth/token_storage.dart';
import '../app_state.dart';

abstract class AuthManager {
  Future signOut();
  Future deleteUser(BuildContext context, String uid);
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

Future<bool> verifyBranchManager() async {
  Logger.i("Starting Manager Verification");

  // Check if user is logged in via API auth
  if (!loggedIn || currentUser == null) {
    Logger.i("No User Signed In, Quitting Manager Verification");
    return false;
  }

  try {
    // Get the current user's token for API calls
    final uid = currentUser?.uid;
    if (uid == null) {
      Logger.w("No auth uid found");
      return false;
    }

    final token = await currentUser?.firebaseUser?.getIdToken();
    await TokenStorage.storeToken(token!);

    // Call API to verify if current user is a branch manager
    final response = await BranchRepository().branchSignIn();

    if (response.success && response.data != null) {
      final data = response.data as Map<String, dynamic>;
      final branchCode = data['branch_code'] as String?;

      if (branchCode != null && branchCode.isNotEmpty) {
        // Store branch reference in app state
        // Note: You may need to update this based on your new backend structure
        // FFAppState().branchRef = 'branch_reference_for_$branchCode';
        Logger.i("Current User is manager of $branchCode");
        FFAppState().branchId = branchCode;
        return true;
      } else {
        Logger.w("User is not a branch manager");
        await TokenStorage.clearAll();
        return false;
      }
    } else {
      Logger.w("Failed to verify branch manager status: ${response.data}");
      Logger.w(response.error);
      await TokenStorage.clearAll();
      return false;
    }
  } catch (e) {
    Logger.e("Error during manager verification: $e");
    await TokenStorage.clearAll();
    return false;
  }
}

Future<bool> verifyVendor() async {
  Logger.i("Starting Vendor Verification");

  // Check if user is logged in via API auth
  if (!loggedIn || currentUser == null) {
    Logger.i("No User Signed In, Quitting Manager Verification");
    return false;
  }

  try {
    // Get the current user's token for API calls
    final uid = currentUser?.uid;
    if (uid == null) {
      Logger.w("No auth uid found");
      return false;
    }

    final token = await currentUser?.firebaseUser?.getIdToken();
    await TokenStorage.storeToken(token!);

    // Call API to verify if current user is a branch manager
    final response = await VendorRepository().signInVendor();

    if (response.success && response.data != null) {
      final data = response.data as Map<String, dynamic>;
      final branchCode = data['branch_code'] as String?;

      if (branchCode != null && branchCode.isNotEmpty) {
        // Store branch reference in app state
        // Note: You may need to update this based on your new backend structure
        // FFAppState().branchRef = 'branch_reference_for_$branchCode';
        Logger.i("Current User is manager of $branchCode");
        FFAppState().branchId = branchCode;
        return true;
      } else {
        Logger.w("User is not a branch manager");
        await TokenStorage.clearAll();
        return false;
      }
    } else {
      Logger.w("Failed to verify branch manager status: ${response.data}");
      Logger.w(response.error);
      await TokenStorage.clearAll();
      return false;
    }
  } catch (e) {
    Logger.e("Error during manager verification: $e");
    await TokenStorage.clearAll();
    return false;
  }
}
