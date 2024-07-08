import '/flutter_flow/flutter_flow_util.dart';
import 'purchase_price_updater_widget.dart' show PurchasePriceUpdaterWidget;
import 'package:flutter/material.dart';

class PurchasePriceUpdaterModel
    extends FlutterFlowModel<PurchasePriceUpdaterWidget> {
  ///  State fields for stateful widgets in this component.

  // State field(s) for purchasePrice widget.
  FocusNode? purchasePriceFocusNode;
  TextEditingController? purchasePriceController;
  String? Function(BuildContext, String?)? purchasePriceControllerValidator;

  /// Initialization and disposal methods.

  @override
  void initState(BuildContext context) {}

  @override
  void dispose() {
    purchasePriceFocusNode?.dispose();
    purchasePriceController?.dispose();
  }

  /// Action blocks are added here.

  /// Additional helper methods are added here.
}
