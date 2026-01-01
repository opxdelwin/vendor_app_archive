import 'package:flutter/foundation.dart';
import 'package:mysanji_shared/auth/base_auth_user_provider.dart';
import 'package:mysanji_shared/repositories/repositories.dart';
import 'package:mysanji_vendor_app/flutter_flow/flutter_flow_util.dart';
import 'package:mysanji_vendor_app/flutter_flow/logger.dart';

/// Global provider for managing the currently logged-in vendor's data
///
/// This provider holds the vendor instance and provides methods to
/// load, update, and clear vendor data throughout the app lifecycle.
class VendorProvider extends ChangeNotifier {
  VendorProvider._internal();

  static final VendorProvider _instance = VendorProvider._internal();
  static VendorProvider get instance => _instance;

  Vendor? _currentVendor;

  /// Get the currently logged-in vendor
  Vendor? get currentVendor => _currentVendor;

  /// Check if a vendor is currently loaded
  bool get hasVendor => _currentVendor != null;

  /// Load the vendor data for the currently authenticated user
  ///
  /// This should be called:
  /// - After successful login
  /// - When the app launches and a user is already authenticated
  Future<void> loadVendorData() async {
    try {
      final appstate = AppStateNotifier.instance;
      Logger.i('Loading vendor data...');

      // Check if user is authenticated
      if (!appstate.loggedIn) {
        Logger.w('Cannot load vendor data: No authenticated user');
        _currentVendor = null;
        notifyListeners();
        return;
      }

      // Fetch vendor data using the signInVendor endpoint
      final vendor = await Repositories.vendors.signInVendor();

      if (vendor == null) {
        Logger.w('Vendor data not found for user: ${currentUser?.uid}');
        _currentVendor = null;
      } else {
        Logger.i('Vendor data loaded successfully: ${vendor.name}');
        _currentVendor = vendor;
      }

      notifyListeners();
    } catch (e) {
      Logger.e('Error loading vendor data: $e');
      _currentVendor = null;
      notifyListeners();
      rethrow;
    }
  }

  /// Update the current vendor instance
  ///
  /// Use this when vendor data is updated elsewhere in the app
  void updateVendor(Vendor vendor) {
    Logger.i('Updating vendor data: ${vendor.name}');
    _currentVendor = vendor;
    notifyListeners();
  }

  /// Clear the current vendor data
  ///
  /// This should be called on logout
  void clearVendor() {
    Logger.i('Clearing vendor data');
    _currentVendor = null;
    notifyListeners();
  }

  /// Refresh vendor data from the backend
  Future<void> refreshVendorData() async {
    Logger.i('Refreshing vendor data...');
    await loadVendorData();
  }
}
