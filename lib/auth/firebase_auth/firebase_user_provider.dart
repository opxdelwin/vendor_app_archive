import 'dart:async';
import 'package:firebase_auth/firebase_auth.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';
import '../base_auth_user_provider.dart';

class MysanjiBranchManagerFirebaseUser extends BaseAuthUser {
  MysanjiBranchManagerFirebaseUser(this.user);

  final User? user;
  @override
  User? get firebaseUser => user;

  @override
  bool get loggedIn => user != null;

  @override
  bool get emailVerified => user?.emailVerified ?? false;

  @override
  AuthUserInfo get authUserInfo => AuthUserInfo(
        uid: user?.uid,
        email: user?.email,
        displayName: user?.displayName,
        photoUrl: user?.photoURL,
        phoneNumber: user?.phoneNumber,
      );

  @override
  Future? delete() async {
    try {
      await user?.delete();
      Logger.i('Firebase user deleted successfully');
    } catch (e) {
      Logger.e('Error deleting Firebase user: $e');
      rethrow;
    }
  }

  @override
  Future? updateEmail(String email) async {
    throw UnimplementedError();
  }

  @override
  Future? sendEmailVerification() async {
    try {
      await user?.sendEmailVerification();
      Logger.i('Firebase email verification sent successfully');
    } catch (e) {
      Logger.e('Error sending Firebase email verification: $e');
      rethrow;
    }
  }

  @override
  Future refreshUser() async {
    try {
      await user?.reload();
      Logger.i('Firebase user refreshed successfully');
    } catch (e) {
      Logger.e('Error refreshing Firebase user: $e');
    }
  }

  static MysanjiBranchManagerFirebaseUser fromUserCredential(
    UserCredential userCredential,
  ) =>
      MysanjiBranchManagerFirebaseUser(userCredential.user);

  static MysanjiBranchManagerFirebaseUser? fromUser(User? user) =>
      user != null ? MysanjiBranchManagerFirebaseUser(user) : null;
}

Stream<MysanjiBranchManagerFirebaseUser>
    mysanjiBranchManagerFirebaseUserStream() =>
        FirebaseAuth.instance.authStateChanges().map(
              (user) => MysanjiBranchManagerFirebaseUser(user),
            );

// Auth state management
StreamSubscription<MysanjiBranchManagerFirebaseUser>? _userStreamSubscription;

/// Initialize Firebase Auth state tracking
Future<void> initializeFirebaseAuth() async {
  Logger.i('Initializing Firebase Auth');

  // Listen to auth state changes
  _userStreamSubscription = mysanjiBranchManagerFirebaseUserStream().listen(
    (user) {
      Logger.i(
        'Firebase auth state changed: ${user.loggedIn ? 'logged in' : 'logged out'}',
      );
      currentUser = user;
    },
    onError: (error) {
      Logger.e('Firebase auth stream error: $error');
    },
  );

  // Set initial user
  final initialUser = FirebaseAuth.instance.currentUser;
  if (initialUser != null) {
    currentUser = MysanjiBranchManagerFirebaseUser(initialUser);
    Logger.i('Initial Firebase user found: ${initialUser.email}');
  } else {
    Logger.i('No initial Firebase user found');
  }
}

/// Clean up Firebase auth state
Future<void> clearFirebaseAuthState() async {
  Logger.i('Clearing Firebase auth state');
  await _userStreamSubscription?.cancel();
  _userStreamSubscription = null;
  currentUser = null;
}

/// Emit auth state change for Firebase
void emitFirebaseAuthStateChange(MysanjiBranchManagerFirebaseUser user) {
  currentUser = user;
  Logger.i('Firebase auth state change emitted');
}
