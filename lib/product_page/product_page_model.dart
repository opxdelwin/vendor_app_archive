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

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {
    listeners = [];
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
}
