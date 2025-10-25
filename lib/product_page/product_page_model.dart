import 'package:mysanji_vendor_app/shared/auth/base_auth_user_provider.dart';
import 'package:mysanji_vendor_app/shared/repositories/product/class.dart';
import 'package:mysanji_vendor_app/shared/repositories/repositories.dart';

import '/flutter_flow/flutter_flow_util.dart';
import 'product_page_widget.dart' show ProductPageWidget;
import 'package:flutter/material.dart';

class ProductPageModel extends FlutterFlowModel<ProductPageWidget> {
  ///  State fields for stateful widgets in this page.

  final unfocusNode = FocusNode();

  // State field(s) for Switch widget.
  bool? _switchValue;
  bool? get switchValue => _switchValue;
  set switchValue(bool? newValue) {
    _switchValue = newValue;
    notifyListeners();
  }

  late List<Function> listeners;

  // search controllers
  TextEditingController? searchKeyController;
  FocusNode? searchKeyFocusNode;

  // Products list
  List<Product> products = [];
  bool isLoading = false;
  String? error;

  /// bulk visibility updates
  bool? _isSelectionVisible;
  bool get isSelectionVisible => _isSelectionVisible ?? false;
  set isSelectionVisible(bool? newValue) {
    _isSelectionVisible = newValue;
    if (newValue == null || !newValue) {
      _selectedIndex = [];
    }
    notifyListeners();
  }

  List<int>? _selectedIndex;
  List<int> get selectedIndex => _selectedIndex ?? [];
  set selectedIndex(List<int>? newValue) {
    _selectedIndex = newValue;
    notifyListeners();
  }

  late List<Product> snapshot;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {
    listeners = [];
    snapshot = [];
    _switchValue ??= true;
    loadProducts();
  }

  @override
  void dispose() {
    unfocusNode.dispose();
    searchKeyController?.dispose();
    searchKeyFocusNode?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.
  void addListener(Function fn) {
    listeners.add(fn);
  }

  void notifyListeners() {
    for (var listener in listeners) {
      listener.call();
    }
  }

  /// Load products from the API
  Future<void> loadProducts() async {
    isLoading = true;
    error = null;
    notifyListeners();

    try {
      // Get current user's UID
      final userId = currentUser?.uid;
      if (userId == null) {
        throw Exception('User not authenticated');
      }

      // Build filters
      final filters = <String, String>{};

      // Filter by vendor ID (current user)
      filters['vendorId'] = userId;

      // Filter by availability if needed
      if (switchValue != null) {
        filters['isAvailable'] = switchValue.toString();
      }

      // Add search query if present
      if (searchKeyController?.text.isNotEmpty == true) {
        filters['search'] = searchKeyController!.text;
      }

      // Fetch products using the repository
      products = await Repositories.products.getAll(filters: filters);
      snapshot = products;
      isLoading = false;
      error = null;
    } catch (e) {
      isLoading = false;
      error = e.toString();
      products = [];
      snapshot = [];
    }

    notifyListeners();
  }

  /// updates the query based on current search bar text
  void updateQuery() {
    loadProducts();
  }
}
