import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import 'package:shared_preferences/shared_preferences.dart';

class TokenStorage {
  static const String _tokenKey = 'auth_token';
  static const String _refreshTokenKey = 'refresh_token';
  static const String _tokenExpiryKey = 'token_expiry';
  static const String _userUidKey = 'user_uid';
  static const String _userEmailKey = 'user_email';
  static const String _userDisplayNameKey = 'user_display_name';
  static const String _userPhotoUrlKey = 'user_photo_url';
  static const String _userPhoneNumberKey = 'user_phone_number';

  /// Store authentication token with optional expiry time
  static Future<bool> storeToken(String token, {DateTime? expiryTime}) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_tokenKey, token);

      if (expiryTime != null) {
        await prefs.setInt(_tokenExpiryKey, expiryTime.millisecondsSinceEpoch);
      }

      Logger.i('Auth token stored successfully');
      return true;
    } catch (e) {
      Logger.e('Error storing token: $e');
      return false;
    }
  }

  /// Store refresh token
  static Future<bool> storeRefreshToken(String refreshToken) async {
    try {
      final prefs = await SharedPreferences.getInstance();
      await prefs.setString(_refreshTokenKey, refreshToken);
      Logger.i('Refresh token stored successfully');
      return true;
    } catch (e) {
      Logger.e('Error storing refresh token: $e');
      return false;
    }
  }

  /// Get stored authentication token
  static Future<String?> getToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_tokenKey);
    } catch (e) {
      Logger.e('Error getting token: $e');
      return null;
    }
  }

  /// Get stored refresh token
  static Future<String?> getRefreshToken() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      return prefs.getString(_refreshTokenKey);
    } catch (e) {
      Logger.e('Error getting refresh token: $e');
      return null;
    }
  }

  /// Check if the stored token is valid (not expired)
  static Future<bool> isTokenValid() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final token = prefs.getString(_tokenKey);

      if (token == null || token.isEmpty) {
        return false;
      }

      // Check token expiry if available
      final expiryTimestamp = prefs.getInt(_tokenExpiryKey);
      if (expiryTimestamp != null) {
        final expiryTime = DateTime.fromMillisecondsSinceEpoch(expiryTimestamp);
        final now = DateTime.now();

        // Add a buffer of 5 minutes before expiry
        final bufferTime = expiryTime.subtract(const Duration(minutes: 5));

        if (now.isAfter(bufferTime)) {
          Logger.w('Token is expired or near expiry');
          return false;
        }
      }

      return true;
    } catch (e) {
      Logger.e('Error checking token validity: $e');
      return false;
    }
  }

  /// Store user information
  static Future<bool> storeUserInfo({
    required String? uid,
    required String? email,
    String? displayName,
    String? photoUrl,
    String? phoneNumber,
  }) async {
    try {
      final prefs = await SharedPreferences.getInstance();

      if (uid != null) {
        await prefs.setString(_userUidKey, uid);
      }
      if (email != null) {
        await prefs.setString(_userEmailKey, email);
      }
      if (displayName != null) {
        await prefs.setString(_userDisplayNameKey, displayName);
      }
      if (photoUrl != null) {
        await prefs.setString(_userPhotoUrlKey, photoUrl);
      }
      if (phoneNumber != null) {
        await prefs.setString(_userPhoneNumberKey, phoneNumber);
      }

      Logger.i('User info stored successfully');
      return true;
    } catch (e) {
      Logger.e('Error storing user info: $e');
      return false;
    }
  }

  /// Get stored user information
  static Future<Map<String, String?>> getUserInfo() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      return {
        'uid': prefs.getString(_userUidKey),
        'email': prefs.getString(_userEmailKey),
        'displayName': prefs.getString(_userDisplayNameKey),
        'photoUrl': prefs.getString(_userPhotoUrlKey),
        'phoneNumber': prefs.getString(_userPhoneNumberKey),
      };
    } catch (e) {
      Logger.e('Error getting user info: $e');
      return {};
    }
  }

  /// Clear all stored authentication data
  static Future<bool> clearAll() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await Future.wait([
        prefs.remove(_tokenKey),
        prefs.remove(_refreshTokenKey),
        prefs.remove(_tokenExpiryKey),
        prefs.remove(_userUidKey),
        prefs.remove(_userEmailKey),
        prefs.remove(_userDisplayNameKey),
        prefs.remove(_userPhotoUrlKey),
        prefs.remove(_userPhoneNumberKey),
      ]);

      Logger.i('All auth data cleared successfully');
      return true;
    } catch (e) {
      Logger.e('Error clearing auth data: $e');
      return false;
    }
  }

  /// Clear only tokens (keep user info)
  static Future<bool> clearTokens() async {
    try {
      final prefs = await SharedPreferences.getInstance();

      await Future.wait([
        prefs.remove(_tokenKey),
        prefs.remove(_refreshTokenKey),
        prefs.remove(_tokenExpiryKey),
      ]);

      Logger.i('Tokens cleared successfully');
      return true;
    } catch (e) {
      Logger.e('Error clearing tokens: $e');
      return false;
    }
  }

  /// Check if user is logged in (has valid token)
  static Future<bool> isLoggedIn() async {
    final token = await getToken();
    return token != null && token.isNotEmpty && await isTokenValid();
  }

  /// Get token expiry time
  static Future<DateTime?> getTokenExpiry() async {
    try {
      final prefs = await SharedPreferences.getInstance();
      final expiryTimestamp = prefs.getInt(_tokenExpiryKey);

      if (expiryTimestamp != null) {
        return DateTime.fromMillisecondsSinceEpoch(expiryTimestamp);
      }

      return null;
    } catch (e) {
      Logger.e('Error getting token expiry: $e');
      return null;
    }
  }
}
