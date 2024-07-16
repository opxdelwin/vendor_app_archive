import 'package:mysanji_vendor_app/auth/firebase_auth/auth_util.dart';
import 'package:mysanji_vendor_app/backend/backend.dart';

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
    updateQuery();
  }

  late List<Function> listeners;

  // search controllers
  TextEditingController? searchKeyController;
  FocusNode? searchKeyFocusNode;

  // stream query for search based product list
  late Stream<List<ProductsRecord>> productsQuery;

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

  late List<ProductsRecord> snapshot;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {
    listeners = [];
    snapshot = [];
    _switchValue ??= true;
    updateQuery();
  }

  @override
  void dispose() {
    unfocusNode.dispose();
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

  /// updates the stream query based on current search bar text
  /// to show the queried item.
  void updateQuery() {
    productsQuery = queryProductsRecord(
      parent: FFAppState().branchRef,
      queryBuilder: (productsRecord) {
        productsRecord = productsRecord
            .where(
              'vendor_id',
              isEqualTo: currentUserUid != '' ? currentUserUid : null,
            )
            .where(
              'show_if',
              isEqualTo: switchValue,
            );

        if (searchKeyController.text != '') {
          productsRecord = productsRecord.whereArrayContainsAny(
            'keyword',
            [searchKeyController.text],
          );
        }

        return productsRecord;
      },
    );
    notifyListeners();
  }
}
