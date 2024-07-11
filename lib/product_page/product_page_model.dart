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

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {
    listeners = [];
    _switchValue ??= true;
    productsQuery = queryProductsRecord(
      parent: FFAppState().branchRef,
      queryBuilder: (productsRecord) => productsRecord
          .where(
            'vendor_id',
            isEqualTo: currentUserUid != '' ? currentUserUid : null,
          )
          .where(
            'show_if',
            isEqualTo: switchValue,
          ),
    );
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
