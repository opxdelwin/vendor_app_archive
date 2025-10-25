import 'dart:async';
import 'package:shared_preferences/shared_preferences.dart';
import '../base_auth_user_provider.dart';

export '../base_auth_user_provider.dart';

class MysanjiBranchManagerApiUser extends BaseAuthUser {
  MysanjiBranchManagerApiUser({
    required this.token,
    required this.userInfo,
  });

  final String? token;
  final AuthUserInfo userInfo;

  @override
  bool get loggedIn => token != null && token!.isNotEmpty;

  @override
  AuthUserInfo get authUserInfo => userInfo;

  @override
  Future? delete() async {
    // Implement API call to delete user account
    // This would typically be a DELETE request to /v1/auth/delete
    await _clearStoredToken();
  }

  @override
  Future? updateEmail(String email) async {
    // Implement API call to update email
    // This would typically be a PUT/PATCH request to /v1/auth/update-email
    throw UnimplementedError('Email update not implemented for API auth');
  }

  @override
  Future? sendEmailVerification() async {
    // Implement API call to send email verification
    // This would typically be a POST request to /v1/auth/send-verification
    throw UnimplementedError('Email verification not implemented for API auth');
  }

  @override
  bool get emailVerified =>
      true; // Assume verified for now, implement as needed

  @override
  Future refreshUser() async {
    // Implement API call to refresh user info
    // This would typically be a GET request to /v1/auth/me
    // For now, we'll just reload from stored preferences
  }

  static Future<void> _clearStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    await prefs.remove('auth_token');
    await prefs.remove('user_uid');
    await prefs.remove('user_email');
    await prefs.remove('user_display_name');
    await prefs.remove('user_photo_url');
    await prefs.remove('user_phone_number');
  }

  static Future<BaseAuthUser?> fromStoredToken() async {
    final prefs = await SharedPreferences.getInstance();
    final token = prefs.getString('auth_token');

    if (token == null || token.isEmpty) {
      return null;
    }

    final userInfo = AuthUserInfo(
      uid: prefs.getString('user_uid'),
      email: prefs.getString('user_email'),
      displayName: prefs.getString('user_display_name'),
      photoUrl: prefs.getString('user_photo_url'),
      phoneNumber: prefs.getString('user_phone_number'),
    );

    return MysanjiBranchManagerApiUser(
      token: token,
      userInfo: userInfo,
    );
  }

  static Future<BaseAuthUser> fromApiResponse(
      Map<String, dynamic> response) async {
    final token = response['token'] as String?;
    final user = response['user'] as Map<String, dynamic>? ?? {};

    final userInfo = AuthUserInfo(
      uid: user['id']?.toString() ?? user['uid']?.toString(),
      email: user['email']?.toString(),
      displayName: user['display_name']?.toString() ?? user['name']?.toString(),
      photoUrl: user['photo_url']?.toString() ?? user['avatar']?.toString(),
      phoneNumber:
          user['phone_number']?.toString() ?? user['phone']?.toString(),
    );

    // Store token and user info in SharedPreferences
    final prefs = await SharedPreferences.getInstance();
    if (token != null) {
      await prefs.setString('auth_token', token);
    }
    if (userInfo.uid != null) {
      await prefs.setString('user_uid', userInfo.uid!);
    }
    if (userInfo.email != null) {
      await prefs.setString('user_email', userInfo.email!);
    }
    if (userInfo.displayName != null) {
      await prefs.setString('user_display_name', userInfo.displayName!);
    }
    if (userInfo.photoUrl != null) {
      await prefs.setString('user_photo_url', userInfo.photoUrl!);
    }
    if (userInfo.phoneNumber != null) {
      await prefs.setString('user_phone_number', userInfo.phoneNumber!);
    }

    currentUser = MysanjiBranchManagerApiUser(
      token: token,
      userInfo: userInfo,
    );

    return currentUser!;
  }
}

// Stream controller for auth state changes
final StreamController<BaseAuthUser> _authStreamController =
    StreamController<BaseAuthUser>.broadcast();

Stream<BaseAuthUser> mysanjiApiUserStream() => _authStreamController.stream;

// Function to emit auth state changes
void emitAuthStateChange(BaseAuthUser user) {
  currentUser = user;
  _authStreamController.add(user);
}

// Function to initialize auth state from stored token on app start
Future<void> initializeAuthState() async {
  final user = await MysanjiBranchManagerApiUser.fromStoredToken();
  if (user != null) {
    currentUser = user;
    _authStreamController.add(user);
  }
}

// Function to clear auth state on logout
Future<void> clearAuthState() async {
  await MysanjiBranchManagerApiUser._clearStoredToken();
  currentUser = null;
  // Create an empty user to represent logged out state
  final emptyUser = MysanjiBranchManagerApiUser(
    token: null,
    userInfo: const AuthUserInfo(),
  );
  _authStreamController.add(emptyUser);
}
