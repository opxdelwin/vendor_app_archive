import 'dart:async';
import 'dart:convert';
import 'package:mysanji_vendor_app/backend/api_requests/api_manager.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import 'api_user_provider.dart';
import 'token_storage.dart';

/// Email authentication utilities for API-based auth
class EmailAuth {
  static const String _baseUrl =
      'https://your-api-domain.com'; // Replace with actual API domain

  /// Sign in with email and password
  static Future<BaseAuthUser?> signInWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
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
        final user = await MysanjiBranchManagerApiUser.fromApiResponse(
            response.jsonBody as Map<String, dynamic>);
        emitAuthStateChange(user);
        Logger.i('Email sign in successful');
        return user;
      } else {
        final errorMsg = response.jsonBody?['message'] ?? 'Sign in failed';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Email sign in error: $e');
      rethrow;
    }
  }

  /// Create account with email and password
  static Future<BaseAuthUser?> createAccountWithEmailAndPassword(
    String email,
    String password,
  ) async {
    try {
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
        final user = await MysanjiBranchManagerApiUser.fromApiResponse(
            response.jsonBody as Map<String, dynamic>);
        emitAuthStateChange(user);
        Logger.i('Account creation successful');
        return user;
      } else {
        final errorMsg =
            response.jsonBody?['message'] ?? 'Account creation failed';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Account creation error: $e');
      rethrow;
    }
  }

  /// Send password reset email
  static Future<void> sendPasswordResetEmail(String email) async {
    try {
      final response = await ApiManager.instance.makeApiCall(
        callName: 'resetPassword',
        apiUrl: '$_baseUrl/v1/auth/reset-password',
        callType: ApiCallType.POST,
        body: jsonEncode({'email': email}),
        bodyType: BodyType.JSON,
      );

      if (response.succeeded) {
        Logger.i('Password reset email sent successfully');
      } else {
        final errorMsg =
            response.jsonBody?['message'] ?? 'Failed to send reset email';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Password reset error: $e');
      rethrow;
    }
  }

  /// Send email verification
  static Future<void> sendEmailVerification() async {
    try {
      if (!loggedIn) {
        throw Exception('No user logged in');
      }

      final token = await TokenStorage.getToken();
      if (token == null) {
        throw Exception('No auth token found');
      }

      final response = await ApiManager.instance.makeApiCall(
        callName: 'sendEmailVerification',
        apiUrl: '$_baseUrl/v1/auth/send-verification',
        callType: ApiCallType.POST,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.succeeded) {
        Logger.i('Email verification sent successfully');
      } else {
        final errorMsg = response.jsonBody?['message'] ??
            'Failed to send verification email';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Email verification error: $e');
      rethrow;
    }
  }
}

/// General authentication utilities
class AuthUtil {
  /// Initialize authentication state on app start
  static Future<void> initialize() async {
    await initializeAuthState();
    Logger.i('Auth utilities initialized');
  }

  /// Check if user is authenticated
  static Future<bool> isAuthenticated() async {
    return await TokenStorage.isLoggedIn();
  }

  /// Sign out current user
  static Future<void> signOut() async {
    try {
      // Optional: Call logout endpoint
      if (loggedIn) {
        final token = await TokenStorage.getToken();
        if (token != null) {
          await ApiManager.instance.makeApiCall(
            callName: 'logout',
            apiUrl: 'https://your-api-domain.com/v1/auth/logout',
            callType: ApiCallType.POST,
            headers: {
              'Authorization': 'Bearer $token',
              'Content-Type': 'application/json',
            },
          );
        }
      }

      await clearAuthState();
      Logger.i('Sign out successful');
    } catch (e) {
      Logger.e('Sign out error: $e');
      // Still clear local state even if server call fails
      await clearAuthState();
    }
  }

  /// Refresh user token
  static Future<bool> refreshToken() async {
    try {
      final refreshToken = await TokenStorage.getRefreshToken();
      if (refreshToken == null) {
        Logger.w('No refresh token available');
        return false;
      }

      final response = await ApiManager.instance.makeApiCall(
        callName: 'refreshToken',
        apiUrl: 'https://your-api-domain.com/v1/auth/refresh',
        callType: ApiCallType.POST,
        body: jsonEncode({'refresh_token': refreshToken}),
        bodyType: BodyType.JSON,
      );

      if (response.succeeded && response.jsonBody != null) {
        final newToken = response.jsonBody['token'] as String?;
        final newRefreshToken = response.jsonBody['refresh_token'] as String?;

        if (newToken != null) {
          await TokenStorage.storeToken(newToken);
          if (newRefreshToken != null) {
            await TokenStorage.storeRefreshToken(newRefreshToken);
          }
          Logger.i('Token refreshed successfully');
          return true;
        }
      }

      Logger.w('Token refresh failed');
      return false;
    } catch (e) {
      Logger.e('Token refresh error: $e');
      return false;
    }
  }

  /// Get current user from stored data
  static Future<BaseAuthUser?> getCurrentUser() async {
    return await MysanjiBranchManagerApiUser.fromStoredToken();
  }

  /// Update user profile
  static Future<void> updateProfile({
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
  }) async {
    try {
      if (!loggedIn) {
        throw Exception('No user logged in');
      }

      final token = await TokenStorage.getToken();
      if (token == null) {
        throw Exception('No auth token found');
      }

      final updateData = <String, dynamic>{};
      if (displayName != null) updateData['display_name'] = displayName;
      if (photoUrl != null) updateData['photo_url'] = photoUrl;
      if (phoneNumber != null) updateData['phone_number'] = phoneNumber;

      if (updateData.isEmpty) {
        return; // Nothing to update
      }

      final response = await ApiManager.instance.makeApiCall(
        callName: 'updateProfile',
        apiUrl: 'https://your-api-domain.com/v1/auth/profile',
        callType: ApiCallType.PUT,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
        body: jsonEncode(updateData),
        bodyType: BodyType.JSON,
      );

      if (response.succeeded) {
        // Update local user info
        if (currentUser != null) {
          final userInfo = currentUser!.authUserInfo;
          final updatedUserInfo = AuthUserInfo(
            uid: userInfo.uid,
            email: userInfo.email,
            displayName: displayName ?? userInfo.displayName,
            photoUrl: photoUrl ?? userInfo.photoUrl,
            phoneNumber: phoneNumber ?? userInfo.phoneNumber,
          );

          final apiUser = currentUser as MysanjiBranchManagerApiUser;
          final updatedUser = MysanjiBranchManagerApiUser(
            token: apiUser.token,
            userInfo: updatedUserInfo,
          );

          emitAuthStateChange(updatedUser);
        }

        Logger.i('Profile updated successfully');
      } else {
        final errorMsg =
            response.jsonBody?['message'] ?? 'Failed to update profile';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Profile update error: $e');
      rethrow;
    }
  }

  /// Delete user account
  static Future<void> deleteAccount() async {
    try {
      if (!loggedIn) {
        throw Exception('No user logged in');
      }

      final token = await TokenStorage.getToken();
      if (token == null) {
        throw Exception('No auth token found');
      }

      final response = await ApiManager.instance.makeApiCall(
        callName: 'deleteAccount',
        apiUrl: 'https://your-api-domain.com/v1/auth/delete',
        callType: ApiCallType.DELETE,
        headers: {
          'Authorization': 'Bearer $token',
          'Content-Type': 'application/json',
        },
      );

      if (response.succeeded) {
        await clearAuthState();
        Logger.i('Account deleted successfully');
      } else {
        final errorMsg =
            response.jsonBody?['message'] ?? 'Failed to delete account';
        throw Exception(errorMsg);
      }
    } catch (e) {
      Logger.e('Account deletion error: $e');
      rethrow;
    }
  }
}
