import 'dart:async';
import 'dart:convert';

import 'package:flutter/material.dart';
import 'package:mysanji_vendor_app/backend/api_requests/api_manager.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import '../auth_manager.dart';
import 'api_user_provider.dart';

export '../base_auth_user_provider.dart';

class ApiAuthManager extends AuthManager
    with
        EmailSignInManager,
        GoogleSignInManager,
        AppleSignInManager,
        AnonymousSignInManager,
        JwtSignInManager,
        GithubSignInManager,
        PhoneSignInManager {
  // Base API URL for authentication endpoints
  static const String _baseUrl =
      'http://dev-sun-core-414875286930.asia-south1.run.app/v1/';

  @override
  Future signOut() async {
    try {
      await clearAuthState();
      Logger.i('User signed out successfully');
    } catch (e) {
      Logger.e('Error during sign out: $e');
      await clearAuthState();
    }
  }

  @override
  Future deleteUser(BuildContext context, String uid) async {
    try {
      if (!loggedIn) {
        Logger.w('Error: delete user attempted with no logged in user!');
        return;
      }

      // Call API to delete user account
      final response = await ApiManager.instance.makeApiCall(
        callName: 'deleteUser',
        apiUrl: '$_baseUrl/customers/$uid',
        callType: ApiCallType.DELETE,
        headers: await _getAuthHeaders(),
      );

      if (response.succeeded) {
        Logger.i('User deleted successfully');
      } else {
        throw Exception('Failed to delete user: ${response.bodyText}');
      }
    } catch (e) {
      Logger.e('Error deleting user: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error deleting account: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Future updateEmail({
    required String email,
    required BuildContext context,
  }) async {
    Logger.w('Update email in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Apple sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future resetPassword({
    required String email,
    required BuildContext context,
  }) async {
    try {
      final response = await ApiManager.instance.makeApiCall(
        callName: 'resetPassword',
        apiUrl: '$_baseUrl/users/resetPassword',
        callType: ApiCallType.POST,
        body: jsonEncode({'email': email}),
        bodyType: BodyType.JSON,
      );

      if (response.succeeded) {
        if (context.mounted) {
          ScaffoldMessenger.of(context).showSnackBar(
            const SnackBar(content: Text('Password reset email sent')),
          );
        }
        Logger.i('Password reset email sent');
      } else {
        throw Exception('Failed to send reset email: ${response.bodyText}');
      }
    } catch (e) {
      Logger.e('Error sending password reset: $e');
      if (context.mounted) {
        ScaffoldMessenger.of(context).hideCurrentSnackBar();
        ScaffoldMessenger.of(context).showSnackBar(
          SnackBar(content: Text('Error: ${e.toString()}')),
        );
      }
    }
  }

  @override
  Future sendEmailVerification() async {
    Logger.w('sendEmailVerification not implemented for API auth');
    return null;
  }

  @override
  Future refreshUser() async {
    try {
      if (!loggedIn) {
        return;
      }

      final response = await ApiManager.instance.makeApiCall(
        callName: 'refreshUser',
        apiUrl: '$_baseUrl/auth/refreshToken',
        callType: ApiCallType.POST,
        headers: await _getAuthHeaders(),
      );

      if (response.succeeded && response.jsonBody != null) {
        final user = await MysanjiBranchManagerApiUser.fromApiResponse({
          'token': (currentUser as MysanjiBranchManagerApiUser).token,
          'user': response.jsonBody,
        });
        emitAuthStateChange(user);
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
      () => _emailSignIn(email, password),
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
      () => _emailCreateAccount(email, password),
      'EMAIL_SIGNUP',
    );
  }

  // Social auth placeholder implementations
  @override
  Future<BaseAuthUser?> signInWithGoogle(BuildContext context) async {
    Logger.w('Google sign-in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Google sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future<BaseAuthUser?> signInWithApple(BuildContext context) async {
    Logger.w('Apple sign-in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Apple sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future<BaseAuthUser?> signInWithGithub(BuildContext context) async {
    Logger.w('GitHub sign-in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('GitHub sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future<BaseAuthUser?> signInAnonymously(BuildContext context) async {
    Logger.w('Anonymous sign-in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Anonymous sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future<BaseAuthUser?> signInWithJwtToken(
    BuildContext context,
    String jwtToken,
  ) async {
    Logger.w('JWT token sign-in not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('JWT token sign-in not yet available')),
      );
    }
    return null;
  }

  @override
  Future<bool> beginPhoneAuth({
    required BuildContext context,
    required String phoneNumber,
    required void Function(BuildContext) onCodeSent,
  }) async {
    Logger.w('Phone auth not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('Phone authentication not yet available')),
      );
    }
    return false;
  }

  @override
  Future<BaseAuthUser?> verifySmsCode({
    required BuildContext context,
    required String smsCode,
  }) async {
    Logger.w('SMS verification not implemented for API auth');
    if (context.mounted) {
      ScaffoldMessenger.of(context).showSnackBar(
        const SnackBar(content: Text('SMS verification not yet available')),
      );
    }
    return null;
  }

  // Private helper methods

  Future<Map<String, String>> _getAuthHeaders() async {
    final headers = <String, String>{
      'Content-Type': 'application/json',
    };

    if (loggedIn && currentUser is MysanjiBranchManagerApiUser) {
      final apiUser = currentUser as MysanjiBranchManagerApiUser;
      if (apiUser.token != null) {
        headers['Authorization'] = 'Bearer ${apiUser.token}';
      }
    }

    return headers;
  }

  Future<Map<String, dynamic>?> _emailSignIn(
      String email, String password) async {
    final response = await ApiManager.instance.makeApiCall(
      callName: 'signin',
      apiUrl: '$_baseUrl/v1/auth/signin',
      callType: ApiCallType.POST,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
      bodyType: BodyType.JSON,
    );

    if (response.succeeded && response.jsonBody != null) {
      return response.jsonBody as Map<String, dynamic>;
    } else {
      final errorMsg = response.jsonBody?['message'] ?? 'Sign in failed';
      throw Exception(errorMsg);
    }
  }

  Future<Map<String, dynamic>?> _emailCreateAccount(
      String email, String password) async {
    final response = await ApiManager.instance.makeApiCall(
      callName: 'signup',
      apiUrl: '$_baseUrl/v1/auth/signup',
      callType: ApiCallType.POST,
      body: jsonEncode({
        'email': email,
        'password': password,
      }),
      bodyType: BodyType.JSON,
    );

    if (response.succeeded && response.jsonBody != null) {
      return response.jsonBody as Map<String, dynamic>;
    } else {
      final errorMsg =
          response.jsonBody?['message'] ?? 'Account creation failed';
      throw Exception(errorMsg);
    }
  }

  Future<BaseAuthUser?> _signInOrCreateAccount(
    BuildContext context,
    Future<Map<String, dynamic>?> Function() authFunc,
    String authProvider,
  ) async {
    try {
      final response = await authFunc();
      if (response != null) {
        final user =
            await MysanjiBranchManagerApiUser.fromApiResponse(response);
        emitAuthStateChange(user);
        Logger.i('$authProvider authentication successful');
        return user;
      }
      return null;
    } catch (e) {
      Logger.e('Error during $authProvider: $e');

      String errorMsg = 'Authentication failed';
      if (e.toString().contains('email-already-in-use')) {
        errorMsg = 'Error: The email is already in use by a different account';
      } else if (e.toString().contains('invalid-credentials') ||
          e.toString().contains('INVALID_LOGIN_CREDENTIALS')) {
        errorMsg = 'Error: The supplied credentials are incorrect or invalid';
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
